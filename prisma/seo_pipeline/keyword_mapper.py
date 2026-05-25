"""
keyword_mapper.py — Extract keywords from coreFeatures (proxy for category/tags).
"""

from __future__ import annotations
import re
from models import ToolInput


def get_primary_keyword(tool: ToolInput) -> str:
    """
    Primary keyword = tool name + first coreFeature distilled.
    e.g. "Remini AI photo enhancement"
    """
    base = tool.name.strip()

    if tool.coreFeatures:
        # Take first feature, extract meaningful words
        first = tool.coreFeatures[0]
        # Remove parenthetical content and special chars
        first = re.sub(r"\(.*?\)", "", first)
        first = re.sub(r"[^\w\s-]", "", first)
        words = first.strip().split()
        # Take max 4 words from first feature
        suffix = " ".join(words[:4]).lower()
        return f"{base} {suffix}"

    return base


def get_lsi_keywords(tool: ToolInput, max_keywords: int = 5) -> list[str]:
    """
    LSI keywords extracted from coreFeatures + useCases.
    Returns unique, short keyword phrases.
    """
    raw_sources = []

    # From coreFeatures (skip first, already used as primary)
    for feat in tool.coreFeatures[1:]:
        # Clean and take first 3-4 meaningful words
        cleaned = re.sub(r"\(.*?\)", "", feat)
        cleaned = re.sub(r"[^\w\s-]", "", cleaned).strip()
        words = cleaned.split()
        if len(words) >= 2:
            raw_sources.append(" ".join(words[:4]).lower())

    # From useCases (take first 2)
    for uc in tool.useCases[:2]:
        cleaned = re.sub(r"\(.*?\)", "", uc)
        cleaned = re.sub(r"[^\w\s-]", "", cleaned).strip()
        words = cleaned.split()
        if len(words) >= 3:
            raw_sources.append(" ".join(words[:3]).lower())

    # Deduplicate and limit
    seen = set()
    result = []
    for kw in raw_sources:
        if kw not in seen:
            seen.add(kw)
            result.append(kw)
        if len(result) >= max_keywords:
            break

    return result
