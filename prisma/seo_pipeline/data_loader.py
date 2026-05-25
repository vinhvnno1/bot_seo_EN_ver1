"""
data_loader.py — Load tool data from JSON file.
"""

from __future__ import annotations
import json
from pathlib import Path

from config import log, INPUT_FILE
from models import ToolInput


def load_tools(path: Path = INPUT_FILE, limit: int | None = None) -> list[ToolInput]:
    """Load tools from JSON, optionally limiting count."""
    log.info("Loading data from %s", path.name)

    with open(path, "r", encoding="utf-8") as f:
        raw: list[dict] = json.load(f)

    if limit:
        raw = raw[:limit]

    tools: list[ToolInput] = []
    for item in raw:
        try:
            tool = ToolInput(
                id=item.get("id", ""),
                name=item.get("name", ""),
                slug=item.get("slug", ""),
                url=item.get("url"),
                description=item.get("description", "") or "",
                shortDesc=item.get("shortDesc", "") or "",
                whatIs=item.get("whatIs"),
                coreFeatures=item.get("coreFeatures") or [],
                useCases=item.get("useCases") or [],
            )
            tools.append(tool)
        except Exception as e:
            log.warning("Skip tool %s: %s", item.get("name", "?"), e)

    log.info("Loaded %d tools", len(tools))
    return tools
