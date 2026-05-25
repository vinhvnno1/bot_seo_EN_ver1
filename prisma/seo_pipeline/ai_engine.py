"""
ai_engine.py — AI Content Generation using Google Gemini (free tier).

Uses google-genai SDK (new) with JSON response format.
"""

from __future__ import annotations
import json
import time
from google import genai
from google.genai import types

from config import (
    log, GOOGLE_AI_API_KEY, GEMINI_MODEL,
    WHATIS_MIN_WORDS, WHATIS_MAX_WORDS,
    SHORTDESC_MIN_CHARS, SHORTDESC_MAX_CHARS,
    DESCRIP_MIN_SENTENCES, DESCRIP_MAX_SENTENCES,
    DESCRIP_WORDS_PER_SENT_MIN, DESCRIP_WORDS_PER_SENT_MAX,
    BLACKLIST_WORDS,
)
from models import ToolInput, SEOContent


# ── Init Gemini client ─────────────────────────────────────────────────
client = genai.Client(api_key=GOOGLE_AI_API_KEY)


def _build_prompt(
    tool: ToolInput,
    primary_kw: str,
    lsi_kws: list[str],
    fail_reasons: list[str] | None = None,
) -> str:
    """Build the SEO content generation prompt."""

    # Build context from available data
    raw_desc = tool.description.strip() or tool.shortDesc.strip() or "No description available."
    features_str = "\n".join(f"- {f}" for f in tool.coreFeatures[:8]) if tool.coreFeatures else "N/A"
    usecases_str = "\n".join(f"- {u}" for u in tool.useCases[:5]) if tool.useCases else "N/A"
    lsi_str = ", ".join(lsi_kws) if lsi_kws else "N/A"
    blacklist_str = ", ".join(f'"{w}"' for w in BLACKLIST_WORDS[:10])

    retry_instruction = ""
    if fail_reasons:
        retry_instruction = f"""
⚠️ PREVIOUS ATTEMPT FAILED. Fix these issues:
{chr(10).join(f'  - {r}' for r in fail_reasons)}

Pay extra attention to the exact length requirements below.
"""

    prompt = f"""You are an expert SEO content writer for AI tool directories.
Generate optimized content for the AI tool "{tool.name}".

{retry_instruction}

=== STRICT REQUIREMENTS ===

1. **whatIs** (CRITICAL):
   - MUST be exactly {WHATIS_MIN_WORDS}-{WHATIS_MAX_WORDS} words (count carefully!)
   - MUST start with "{tool.name}"
   - Include the primary keyword naturally
   - State the main benefit in one clear sentence
   - Example format: "{tool.name} is a/an [type] that [main benefit] for [target users]."

2. **shortDesc** (CRITICAL):
   - MUST be exactly {SHORTDESC_MIN_CHARS}-{SHORTDESC_MAX_CHARS} characters (count carefully!)
   - Must be a COMPLETE sentence ending with a period
   - Do NOT end with "..."
   - Evoke user intent and include action words
   - Mention the primary benefit

3. **description** (CRITICAL):
   - MUST be exactly {DESCRIP_MIN_SENTENCES}-{DESCRIP_MAX_SENTENCES} sentences
   - Each sentence MUST be {DESCRIP_WORDS_PER_SENT_MIN}-{DESCRIP_WORDS_PER_SENT_MAX} words
   - Include at least 1 LSI keyword naturally
   - Focus on benefits over features
   - Write in third person

=== KEYWORDS ===
Primary keyword: {primary_kw}
LSI keywords: {lsi_str}

=== SOURCE DATA ===
Tool name: {tool.name}
URL: {tool.url or 'N/A'}

Raw description:
{raw_desc[:1500]}

Core features:
{features_str}

Use cases:
{usecases_str}

=== RULES ===
- Do NOT use these words: {blacklist_str}
- Do NOT invent features or statistics not in the source data
- Do NOT repeat the same idea across the 3 fields
- Write naturally — avoid keyword stuffing
- Use active voice

=== OUTPUT FORMAT ===
Return ONLY valid JSON with these exact keys:
{{"whatIs": "...", "shortDesc": "...", "description": "..."}}
"""
    return prompt


def generate_content(
    tool: ToolInput,
    primary_kw: str,
    lsi_kws: list[str],
    fail_reasons: list[str] | None = None,
) -> SEOContent | None:
    """
    Generate SEO content using Gemini.
    Returns SEOContent or None on failure.
    """
    prompt = _build_prompt(tool, primary_kw, lsi_kws, fail_reasons)
    raw_text = ""

    try:
        log.debug("Calling Gemini for: %s", tool.name)

        response = client.models.generate_content(
            model=GEMINI_MODEL,
            contents=prompt,
            config=types.GenerateContentConfig(
                response_mime_type="application/json",
                temperature=0.7,
            ),
        )

        if not response.text:
            log.error("Empty response from Gemini for: %s", tool.name)
            return None

        # Parse JSON response
        raw_text = response.text.strip()
        # Handle markdown code blocks if present
        if raw_text.startswith("```"):
            raw_text = raw_text.split("\n", 1)[1]
            raw_text = raw_text.rsplit("```", 1)[0]

        data = json.loads(raw_text)

        content = SEOContent(
            whatIs=data.get("whatIs", "").strip(),
            shortDesc=data.get("shortDesc", "").strip(),
            description=data.get("description", "").strip(),
        )

        log.info("✓ Generated content for: %s", tool.name)
        return content

    except json.JSONDecodeError as e:
        log.error("JSON parse error for %s: %s", tool.name, e)
        log.debug("Raw response: %s", raw_text[:500])
        return None
    except Exception as e:
        log.error("Gemini API error for %s: %s", tool.name, e)
        return None
