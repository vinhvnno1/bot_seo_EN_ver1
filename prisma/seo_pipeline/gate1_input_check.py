"""
gate1_input_check.py — Gate 1: Input Quality Check.

Validates input data quality BEFORE sending to AI (saves tokens).
"""

from __future__ import annotations
import re
from models import ToolInput
from config import log


def check_input_quality(tool: ToolInput) -> tuple[float, bool, list[str]]:
    """
    Score input quality 0-100.
    Returns: (score, pass_flag, issues_list)
    """
    score = 100.0
    issues: list[str] = []

    # ── Rule 1: Name exists and is reasonable ──
    name = tool.name.strip()
    if not name:
        issues.append("REJECT: Empty tool name")
        return 0.0, False, issues
    if len(name) < 2:
        issues.append("REJECT: Tool name too short")
        return 0.0, False, issues
    # Check if name is just special chars
    if not re.search(r"[a-zA-Z]", name):
        issues.append("REJECT: Tool name has no letters")
        return 0.0, False, issues

    # ── Rule 2: Description exists and has substance ──
    desc = tool.description.strip()
    if not desc:
        score -= 30
        issues.append("WARN: Empty description (will use shortDesc as context)")
    else:
        desc_words = len(desc.split())
        if desc_words < 10:
            score -= 25
            issues.append(f"WARN: Description very short ({desc_words} words)")
        elif desc_words < 30:
            score -= 10
            issues.append(f"INFO: Description short ({desc_words} words)")

        # Check for spam / repetition
        words = desc.lower().split()
        if len(words) > 10:
            unique_ratio = len(set(words)) / len(words)
            if unique_ratio < 0.3:
                issues.append("REJECT: Description appears to be spam (high repetition)")
                return 0.0, False, issues

        # Check for excessive special characters
        special_count = sum(1 for c in desc if not c.isalnum() and not c.isspace())
        if len(desc) > 0 and special_count / len(desc) > 0.3:
            score -= 15
            issues.append("WARN: High special character ratio in description")

    # ── Rule 3: Has core features ──
    if not tool.coreFeatures:
        score -= 15
        issues.append("WARN: No coreFeatures (keyword extraction limited)")

    # ── Rule 4: Has existing shortDesc ──
    if not tool.shortDesc.strip():
        score -= 10
        issues.append("INFO: No existing shortDesc")

    # ── Determine pass/fail ──
    passed = score >= 40  # lenient threshold — we try to generate for most
    if not passed:
        log.warning("Gate1 FAIL: %s (score=%.0f) — %s", tool.name, score, issues)

    return score, passed, issues
