"""
scraper_theresanaiforthat.py
────────────────────────────────────────────────────────────────
Scrape AI-tool listings from https://theresanaiforthat.com/

Strategy
  Method A (preferred) – intercept hidden XHR/Fetch JSON responses
                         while scrolling (no fragile CSS selectors).
  Method B (fallback)  – grab full DOM text, strip noise, send to an
                         LLM (via litellm) and let it return
                         structured JSON matching the Pydantic schema.

Requirements: see requirements_scraper.txt
"""

from __future__ import annotations

import asyncio
import json
import logging
import os
import random
import re
import time
from pathlib import Path
from typing import Any, Dict, List, Optional
from urllib.parse import urlparse

# ── third-party ────────────────────────────────────────────────
from playwright.async_api import (
    Page,
    Response,
    async_playwright,
    TimeoutError as PlaywrightTimeoutError,
)
from playwright_stealth import stealth_async
from pydantic import BaseModel, Field, field_validator
import litellm

# ══════════════════════════════════════════════════════════════
# LOGGING
# ══════════════════════════════════════════════════════════════
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s  %(levelname)-8s  %(name)s │ %(message)s",
    datefmt="%H:%M:%S",
)
log = logging.getLogger("taiaft_scraper")

# ══════════════════════════════════════════════════════════════
# CONFIGURATION  (override via env-vars or edit here)
# ══════════════════════════════════════════════════════════════
TARGET_URL: str = "https://theresanaiforthat.com/"
HEADLESS: bool = os.getenv("HEADLESS", "false").lower() == "true"

# How many scroll cycles before giving up on Method A
SCROLL_ROUNDS: int = int(os.getenv("SCROLL_ROUNDS", "12"))

# Where to write results
OUTPUT_PATH: Path = Path(os.getenv("OUTPUT_PATH", "ai_tools_output.json"))

# LLM model for Method B  (any model supported by litellm)
LLM_MODEL: str = os.getenv("LLM_MODEL", "gpt-4o-mini")

# Maximum chars fed to the LLM (keep under the model's context window)
LLM_MAX_CHARS: int = int(os.getenv("LLM_MAX_CHARS", "20000"))

# ══════════════════════════════════════════════════════════════
# USER-AGENT POOL  – rotated randomly to avoid fingerprinting
# ══════════════════════════════════════════════════════════════
USER_AGENTS: List[str] = [
    (
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
        "AppleWebKit/537.36 (KHTML, like Gecko) "
        "Chrome/125.0.0.0 Safari/537.36"
    ),
    (
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) "
        "AppleWebKit/537.36 (KHTML, like Gecko) "
        "Chrome/124.0.0.0 Safari/537.36"
    ),
    (
        "Mozilla/5.0 (X11; Linux x86_64) "
        "AppleWebKit/537.36 (KHTML, like Gecko) "
        "Chrome/123.0.0.0 Safari/537.36"
    ),
    (
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:126.0) "
        "Gecko/20100101 Firefox/126.0"
    ),
]

# API URL fragments that signal a data-bearing response
API_PATTERNS: List[str] = [
    "/api/",
    "graphql",
    "/tools",
    "/search",
    "tasks=",
    "query=",
    "/ais",
    ".json",
]

# ══════════════════════════════════════════════════════════════
# PYDANTIC SCHEMA
# ══════════════════════════════════════════════════════════════
class AITool(BaseModel):
    name: str = Field(..., description="Name of the AI tool")
    description: str = Field(
        default="", description="Short description / main use case"
    )
    categories: List[str] = Field(
        default_factory=list, description="Categories or tags"
    )
    pricing: str = Field(
        default="Unknown",
        description="Pricing tier: Free | Freemium | Paid | Unknown",
    )
    url: Optional[str] = Field(None, description="Tool website URL")

    @field_validator("pricing")
    @classmethod
    def normalise_pricing(cls, v: str) -> str:
        """Normalise free-form pricing strings to canonical labels."""
        v = v.strip()
        lower = v.lower()
        if lower in ("free", "gratis", "freeware"):
            return "Free"
        if lower in ("freemium", "free & paid", "free/paid", "free trial"):
            return "Freemium"
        if lower in ("paid", "premium", "subscription", "commercial"):
            return "Paid"
        return v if v else "Unknown"


class ExtractionResult(BaseModel):
    tools: List[AITool] = Field(default_factory=list)
    source: str
    total_count: int = 0


# ══════════════════════════════════════════════════════════════
# NETWORK INTERCEPTOR
# ══════════════════════════════════════════════════════════════
class NetworkInterceptor:
    """
    Registers a Playwright response handler and buffers every JSON
    response whose URL matches one of the API_PATTERNS.
    """

    def __init__(self) -> None:
        self._captured: List[Dict[str, Any]] = []

    # ── Playwright event callback ──────────────────────────────
    async def on_response(self, response: Response) -> None:
        url = response.url
        content_type = response.headers.get("content-type", "")

        if "json" not in content_type:
            return
        if response.status != 200:
            return
        if not any(p in url for p in API_PATTERNS):
            return

        try:
            body = await response.json()
            log.info("  [intercept] %s", url)
            self._captured.append({"url": url, "data": body})
        except Exception as exc:
            log.debug("  Could not parse JSON from %s: %s", url, exc)

    # ── public helpers ─────────────────────────────────────────
    @property
    def has_data(self) -> bool:
        return bool(self._captured)

    @property
    def captured(self) -> List[Dict[str, Any]]:
        return self._captured


# ══════════════════════════════════════════════════════════════
# HUMAN-LIKE SCROLLING
# ══════════════════════════════════════════════════════════════
async def human_scroll(page: Page, rounds: int = SCROLL_ROUNDS) -> None:
    """
    Scroll the page in a human-like pattern to trigger lazy-loaded content
    and provoke API requests.
    """
    log.info("Starting human scroll  (%d rounds)…", rounds)

    for i in range(rounds):
        distance = random.randint(280, 720)

        await page.evaluate(
            f"window.scrollBy({{ top: {distance}, behavior: 'smooth' }})"
        )

        # Occasionally glance back up (very human)
        if random.random() < 0.25:
            up = random.randint(60, 200)
            await asyncio.sleep(random.uniform(0.2, 0.6))
            await page.evaluate(
                f"window.scrollBy({{ top: -{up}, behavior: 'smooth' }})"
            )

        sleep = random.uniform(1.2, 3.5)
        log.debug("  round %02d/%02d  ▼%dpx  sleep %.1fs", i + 1, rounds, distance, sleep)
        await asyncio.sleep(sleep)

    # Scroll back to top so the full page is in a predictable state
    await page.evaluate("window.scrollTo({ top: 0, behavior: 'smooth' })")
    await asyncio.sleep(1.2)
    log.info("Scroll complete.")


# ══════════════════════════════════════════════════════════════
# METHOD A  – parse intercepted API JSON
# ══════════════════════════════════════════════════════════════
_KNOWN_LIST_KEYS = ("data", "tools", "results", "items", "hits", "records", "ais")
_KNOWN_SUB_KEYS = ("data", "items", "results", "nodes", "edges")


def _dig_list(obj: Any) -> List[Any]:
    """Recursively find the first list with dict items in a JSON blob."""
    if isinstance(obj, list) and obj and isinstance(obj[0], dict):
        return obj
    if isinstance(obj, dict):
        for key in _KNOWN_LIST_KEYS:
            if key in obj:
                result = _dig_list(obj[key])
                if result:
                    return result
        # one more level deep
        for value in obj.values():
            if isinstance(value, (dict, list)):
                result = _dig_list(value)
                if result:
                    return result
    return []


def _parse_item(item: Dict[str, Any]) -> Optional[AITool]:
    """Map arbitrary JSON keys → AITool, best-effort."""
    name = (
        item.get("name")
        or item.get("title")
        or item.get("tool_name")
        or item.get("toolName")
        or item.get("label")
        or ""
    )
    if not name:
        return None

    description = (
        item.get("description")
        or item.get("tagline")
        or item.get("short_description")
        or item.get("shortDescription")
        or item.get("summary")
        or item.get("excerpt")
        or ""
    )

    # ── categories ───────────────────────────────────────────
    categories: List[str] = []
    for key in ("categories", "tags", "category", "task_types", "tasks", "topics"):
        raw = item.get(key)
        if not raw:
            continue
        if isinstance(raw, list):
            categories = [
                str(c.get("name", c) if isinstance(c, dict) else c)
                for c in raw
                if c
            ]
            break
        if isinstance(raw, str):
            categories = [raw]
            break

    # ── pricing ───────────────────────────────────────────────
    pricing = "Unknown"
    for key in ("pricing", "price", "pricing_type", "pricingType", "plan", "tier"):
        raw = item.get(key)
        if not raw:
            continue
        if isinstance(raw, dict):
            pricing = str(raw.get("type") or raw.get("label") or "Unknown")
        else:
            pricing = str(raw)
        break

    url = item.get("url") or item.get("website") or item.get("link") or item.get("href")

    try:
        return AITool(
            name=str(name),
            description=str(description),
            categories=categories,
            pricing=pricing,
            url=str(url) if url else None,
        )
    except Exception as exc:
        log.warning("  Skipping item (validation error): %s", exc)
        return None


def parse_api_responses(captured: List[Dict[str, Any]]) -> List[AITool]:
    """Extract AITool objects from all buffered API responses."""
    tools: List[AITool] = []
    seen: set[str] = set()

    for resp in captured:
        items = _dig_list(resp["data"])
        log.debug("  Response from %s → %d candidate items", resp["url"], len(items))

        for item in items:
            tool = _parse_item(item)
            if tool and tool.name not in seen:
                seen.add(tool.name)
                tools.append(tool)

    return tools


# ══════════════════════════════════════════════════════════════
# METHOD B  – DOM extraction + LLM
# ══════════════════════════════════════════════════════════════
async def get_dom_text(page: Page) -> str:
    """
    Strip script/style/nav noise from the DOM and return plain text.
    Capped at LLM_MAX_CHARS so we don't blow the model's context.
    """
    log.info("Extracting DOM text for LLM fallback…")

    await page.evaluate(
        """
        ['script','style','noscript','iframe','svg',
         'header','footer','nav','aside'].forEach(tag => {
            document.querySelectorAll(tag).forEach(el => el.remove());
        });
        """
    )

    text: str = await page.evaluate(
        "() => document.body ? document.body.innerText : ''"
    )

    # Collapse excessive blank lines / spaces
    text = re.sub(r"\n{3,}", "\n\n", text)
    text = re.sub(r"[ \t]{2,}", " ", text)

    clipped = text[:LLM_MAX_CHARS]
    log.info("  DOM text length: %d chars (clipped to %d)", len(text), len(clipped))
    return clipped


_LLM_SCHEMA_EXAMPLE = json.dumps(
    {
        "tools": [
            {
                "name": "Tool Name",
                "description": "What the tool does (one sentence)",
                "categories": ["Copywriting", "Video"],
                "pricing": "Free|Freemium|Paid|Unknown",
                "url": "https://example.com or null",
            }
        ]
    },
    indent=2,
)

_LLM_SYSTEM = (
    "You are a data extraction engine. "
    "Return ONLY valid JSON — no markdown fences, no explanation."
)

_LLM_USER_TEMPLATE = """Extract every distinct AI tool you can identify from the text below.

Return a JSON object matching this exact schema:
{schema}

Rules:
- Extract as many tools as possible.
- pricing MUST be exactly one of: "Free", "Freemium", "Paid", "Unknown".
- categories should be short use-case tags (e.g. "Image Generation", "Copywriting").
- If a field is not found, use "" for strings or [] for arrays.
- url: null if not found.

Website text:
{text}"""


async def extract_with_llm(text: str) -> List[AITool]:
    """Call the configured LLM and parse its JSON into AITool objects."""
    log.info("Calling LLM (%s) for extraction…", LLM_MODEL)

    prompt = _LLM_USER_TEMPLATE.format(schema=_LLM_SCHEMA_EXAMPLE, text=text)

    try:
        response = await asyncio.to_thread(
            litellm.completion,
            model=LLM_MODEL,
            messages=[
                {"role": "system", "content": _LLM_SYSTEM},
                {"role": "user", "content": prompt},
            ],
            temperature=0.05,
            response_format={"type": "json_object"},
        )

        raw = response.choices[0].message.content or "{}"
        data = json.loads(raw)
        items = data.get("tools", [])

        tools: List[AITool] = []
        for item in items:
            try:
                tools.append(AITool(**item))
            except Exception as exc:
                log.warning("  Skipping LLM item (validation): %s", exc)

        log.info("  LLM returned %d tools.", len(tools))
        return tools

    except Exception as exc:
        log.error("  LLM extraction failed: %s", exc, exc_info=True)
        return []


# ══════════════════════════════════════════════════════════════
# CLOUDFLARE CHALLENGE DETECTION
# ══════════════════════════════════════════════════════════════
async def wait_for_cloudflare(page: Page, max_wait: float = 30.0) -> None:
    """
    Block until the Cloudflare challenge page disappears or we time out.
    Polls the page title every 2 seconds.
    """
    cf_phrases = ("just a moment", "attention required", "checking your browser")
    deadline = time.monotonic() + max_wait

    while time.monotonic() < deadline:
        title = (await page.title()).lower()
        if not any(p in title for p in cf_phrases):
            log.info("Cloudflare cleared (title: %r).", await page.title())
            return
        remaining = round(deadline - time.monotonic())
        log.warning("  CF challenge detected — waiting… (%ds left)", remaining)
        await asyncio.sleep(2.0)

    log.warning("Cloudflare wait timed out — proceeding anyway.")


# ══════════════════════════════════════════════════════════════
# BROWSER FACTORY
# ══════════════════════════════════════════════════════════════
async def build_context(p):
    """Launch a stealth Chromium context that resembles a real user."""
    browser = await p.chromium.launch(
        headless=HEADLESS,
        args=[
            "--no-sandbox",
            "--disable-setuid-sandbox",
            "--disable-blink-features=AutomationControlled",
            "--disable-infobars",
            "--window-size=1920,1080",
        ],
    )

    context = await browser.new_context(
        viewport={"width": 1920, "height": 1080},
        user_agent=random.choice(USER_AGENTS),
        locale="en-US",
        timezone_id="America/New_York",
        java_script_enabled=True,
        extra_http_headers={
            "Accept-Language": "en-US,en;q=0.9",
            "Accept-Encoding": "gzip, deflate, br",
            "Accept": (
                "text/html,application/xhtml+xml,"
                "application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8"
            ),
            "Connection": "keep-alive",
            "Upgrade-Insecure-Requests": "1",
            "Sec-Fetch-Dest": "document",
            "Sec-Fetch-Mode": "navigate",
            "Sec-Fetch-Site": "none",
            "Sec-Fetch-User": "?1",
        },
    )

    return browser, context


# ══════════════════════════════════════════════════════════════
# MAIN EXTRACTION PIPELINE
# ══════════════════════════════════════════════════════════════
async def extract_ai_tools() -> ExtractionResult:
    """
    Full pipeline:
      1. Launch stealth browser
      2. Navigate to TARGET_URL
      3. Handle Cloudflare
      4. Scroll + intercept API responses  (Method A)
      5. Fall back to DOM + LLM             (Method B)
      6. Return ExtractionResult
    """
    interceptor = NetworkInterceptor()

    async with async_playwright() as p:
        log.info("Launching browser  (headless=%s)…", HEADLESS)
        browser, context = await build_context(p)
        page = await context.new_page()

        # ── apply stealth patches ─────────────────────────────
        await stealth_async(page)

        # ── register network interceptor ──────────────────────
        page.on("response", interceptor.on_response)

        try:
            # Natural pre-navigation pause
            await asyncio.sleep(random.uniform(0.8, 2.0))

            log.info("Navigating to %s …", TARGET_URL)
            await page.goto(
                TARGET_URL,
                wait_until="domcontentloaded",
                timeout=60_000,
            )

            # ── Cloudflare handling ───────────────────────────
            await wait_for_cloudflare(page, max_wait=35.0)

            # Let the page fully settle
            try:
                await page.wait_for_load_state("networkidle", timeout=20_000)
            except PlaywrightTimeoutError:
                log.warning("networkidle timed out — page may still be loading.")

            await asyncio.sleep(random.uniform(2.0, 4.0))

            # ── scroll to trigger lazy-load + API calls ───────
            await human_scroll(page, rounds=SCROLL_ROUNDS)

            # Drain any in-flight requests
            await asyncio.sleep(2.5)

            # ══ Method A ══════════════════════════════════════
            if interceptor.has_data:
                log.info(
                    "Method A: %d API responses captured — parsing…",
                    len(interceptor.captured),
                )
                tools = parse_api_responses(interceptor.captured)

                if tools:
                    log.info("Method A SUCCESS — %d unique tools extracted.", len(tools))
                    return ExtractionResult(
                        tools=tools,
                        source="Method A (API intercept)",
                        total_count=len(tools),
                    )
                log.warning("Method A: responses found but no tools parsed — falling back.")
            else:
                log.info("Method A: no matching API responses — falling back to Method B.")

            # ══ Method B ══════════════════════════════════════
            dom_text = await get_dom_text(page)
            tools = await extract_with_llm(dom_text)

            return ExtractionResult(
                tools=tools,
                source="Method B (DOM + LLM)",
                total_count=len(tools),
            )

        except PlaywrightTimeoutError as exc:
            log.error("Navigation timeout: %s", exc)
        except Exception as exc:
            log.error("Unexpected error during extraction: %s", exc, exc_info=True)

        return ExtractionResult(tools=[], source="Error", total_count=0)

    # browser / context closed automatically by async context manager


# ══════════════════════════════════════════════════════════════
# OUTPUT HELPERS
# ══════════════════════════════════════════════════════════════
def save_results(result: ExtractionResult, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    payload = [tool.model_dump() for tool in result.tools]
    path.write_text(
        json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    log.info("Results saved → %s", path.resolve())


def print_summary(result: ExtractionResult) -> None:
    separator = "─" * 55
    log.info(separator)
    log.info("Extraction complete!")
    log.info("  Source      : %s", result.source)
    log.info("  Total tools : %d", result.total_count)
    log.info(separator)

    if result.tools:
        log.info("Preview (first 8):")
        for i, tool in enumerate(result.tools[:8], 1):
            cats = ", ".join(tool.categories[:3]) or "—"
            log.info("  %2d. %-35s [%s] %s", i, tool.name, tool.pricing, cats)


# ══════════════════════════════════════════════════════════════
# ENTRY POINT
# ══════════════════════════════════════════════════════════════
async def main() -> ExtractionResult:
    log.info("═" * 55)
    log.info("  AI Tool Extractor  ▶  %s", TARGET_URL)
    log.info("═" * 55)

    result = await extract_ai_tools()

    print_summary(result)

    if result.tools:
        save_results(result, OUTPUT_PATH)
    else:
        log.warning("No tools extracted — nothing saved.")

    return result


if __name__ == "__main__":
    asyncio.run(main())
