"""
gate2_validator.py — Gate 2: Rule-based SEO Validator.

Scores AI-generated content against quantitative + qualitative rules.
Total possible: 100. Pass threshold: configurable (default 70).
"""

from __future__ import annotations
import re

from config import (
    WHATIS_MIN_WORDS, WHATIS_MAX_WORDS,
    SHORTDESC_MIN_CHARS, SHORTDESC_MAX_CHARS,
    DESCRIP_MIN_SENTENCES, DESCRIP_MAX_SENTENCES,
    DESCRIP_WORDS_PER_SENT_MIN, DESCRIP_WORDS_PER_SENT_MAX,
    VALIDATOR_PASS_SCORE, BLACKLIST_WORDS,
)
from models import SEOContent, ToolInput, ValidatorResult


def _count_words(text: str) -> int:
    return len(text.split())


def _count_sentences(text: str) -> list[str]:
    """Split text into sentences (period/!/? followed by space or end)."""
    sentences = re.split(r'(?<=[.!?])\s+', text.strip())
    return [s.strip() for s in sentences if s.strip()]


def validate(
    content: SEOContent,
    tool: ToolInput,
    primary_kw: str,
) -> ValidatorResult:
    """
    Validate SEO content against rules.
    Returns ValidatorResult with score, pass flag, issues list.
    """
    score = 0
    issues: list[str] = []
    breakdown: dict[str, int] = {}

    # ══════════════════════════════════════════════════════════════════
    # WHATIS RULES (40 points max)
    # ══════════════════════════════════════════════════════════════════
    wi = content.whatIs
    wi_words = _count_words(wi)

    # Rule: Word count (15 pts)
    if WHATIS_MIN_WORDS <= wi_words <= WHATIS_MAX_WORDS:
        score += 15
        breakdown["whatIs_length"] = 15
    else:
        diff = min(abs(wi_words - WHATIS_MIN_WORDS), abs(wi_words - WHATIS_MAX_WORDS))
        partial = max(0, 15 - diff * 3)  # lose 3 pts per word off
        score += partial
        breakdown["whatIs_length"] = partial
        issues.append(f"whatIs: {wi_words} words (need {WHATIS_MIN_WORDS}-{WHATIS_MAX_WORDS})")

    # Rule: Starts with tool name (10 pts)
    if wi.lower().startswith(tool.name.lower()):
        score += 10
        breakdown["whatIs_starts_name"] = 10
    else:
        breakdown["whatIs_starts_name"] = 0
        issues.append(f'whatIs: does not start with "{tool.name}"')

    # Rule: Contains primary keyword (10 pts)
    kw_words = primary_kw.lower().split()
    # Check if at least half of keyword words appear
    matches = sum(1 for w in kw_words if w in wi.lower())
    kw_ratio = matches / max(len(kw_words), 1)
    kw_pts = int(10 * min(kw_ratio * 1.5, 1))  # generous
    score += kw_pts
    breakdown["whatIs_keyword"] = kw_pts
    if kw_pts < 7:
        issues.append("whatIs: primary keyword weakly present")

    # Rule: Complete sentence (5 pts)
    if wi.rstrip().endswith((".","!","?")):
        score += 5
        breakdown["whatIs_sentence"] = 5
    else:
        breakdown["whatIs_sentence"] = 0
        issues.append("whatIs: not a complete sentence (no period)")

    # ══════════════════════════════════════════════════════════════════
    # SHORTDESC RULES (25 points max)
    # ══════════════════════════════════════════════════════════════════
    sd = content.shortDesc
    sd_chars = len(sd)

    # Rule: Character count (15 pts)
    if SHORTDESC_MIN_CHARS <= sd_chars <= SHORTDESC_MAX_CHARS:
        score += 15
        breakdown["shortDesc_length"] = 15
    else:
        diff = min(abs(sd_chars - SHORTDESC_MIN_CHARS), abs(sd_chars - SHORTDESC_MAX_CHARS))
        partial = max(0, 15 - diff // 3)  # lose 1 pt per 3 chars off
        score += partial
        breakdown["shortDesc_length"] = partial
        issues.append(f"shortDesc: {sd_chars} chars (need {SHORTDESC_MIN_CHARS}-{SHORTDESC_MAX_CHARS})")

    # Rule: No trailing ellipsis (5 pts)
    if not sd.strip().endswith("..."):
        score += 5
        breakdown["shortDesc_no_ellipsis"] = 5
    else:
        breakdown["shortDesc_no_ellipsis"] = 0
        issues.append("shortDesc: ends with '...'")

    # Rule: Complete sentence (5 pts)
    if sd.rstrip().endswith((".", "!", "?")):
        score += 5
        breakdown["shortDesc_sentence"] = 5
    else:
        breakdown["shortDesc_sentence"] = 0
        issues.append("shortDesc: not a complete sentence")

    # ══════════════════════════════════════════════════════════════════
    # DESCRIPTION RULES (25 points max)
    # ══════════════════════════════════════════════════════════════════
    desc = content.description
    sentences = _count_sentences(desc)
    num_sents = len(sentences)

    # Rule: Sentence count (10 pts)
    if DESCRIP_MIN_SENTENCES <= num_sents <= DESCRIP_MAX_SENTENCES:
        score += 10
        breakdown["desc_sent_count"] = 10
    else:
        partial = max(0, 10 - abs(num_sents - DESCRIP_MAX_SENTENCES) * 4)
        score += partial
        breakdown["desc_sent_count"] = partial
        issues.append(f"description: {num_sents} sentences (need {DESCRIP_MIN_SENTENCES}-{DESCRIP_MAX_SENTENCES})")

    # Rule: Words per sentence (10 pts)
    words_ok = 0
    for s in sentences:
        wc = _count_words(s)
        if DESCRIP_WORDS_PER_SENT_MIN <= wc <= DESCRIP_WORDS_PER_SENT_MAX:
            words_ok += 1
    if sentences:
        ratio = words_ok / len(sentences)
        pts = int(10 * ratio)
        score += pts
        breakdown["desc_words_per_sent"] = pts
        if ratio < 1.0:
            bad_sents = [f"{_count_words(s)}w" for s in sentences
                         if not (DESCRIP_WORDS_PER_SENT_MIN <= _count_words(s) <= DESCRIP_WORDS_PER_SENT_MAX)]
            issues.append(f"description: sentence word counts off: {', '.join(bad_sents)}")
    else:
        breakdown["desc_words_per_sent"] = 0
        issues.append("description: no sentences found")

    # Rule: LSI keyword presence (5 pts)
    desc_lower = desc.lower()
    if any(w in desc_lower for w in primary_kw.lower().split()[:3]):
        score += 5
        breakdown["desc_keyword"] = 5
    else:
        breakdown["desc_keyword"] = 0
        issues.append("description: primary keyword missing")

    # ══════════════════════════════════════════════════════════════════
    # QUALITY RULES (10 points max)
    # ══════════════════════════════════════════════════════════════════
    all_text = f"{wi} {sd} {desc}".lower()

    # Rule: No blacklisted words (5 pts)
    found_blacklist = [w for w in BLACKLIST_WORDS if w in all_text]
    if not found_blacklist:
        score += 5
        breakdown["no_blacklist"] = 5
    else:
        breakdown["no_blacklist"] = 0
        issues.append(f"blacklisted words found: {', '.join(found_blacklist)}")

    # Rule: No excessive repetition across fields (5 pts)
    # Check if whatIs content doesn't repeat in description verbatim
    wi_lower = wi.lower()
    sd_lower = sd.lower()
    desc_lower = desc.lower()
    # Simple overlap check: if >60% of whatIs words appear consecutively in description
    wi_words_list = wi_lower.split()
    overlap = sum(1 for w in wi_words_list if w in desc_lower)
    overlap_ratio = overlap / max(len(wi_words_list), 1)
    if overlap_ratio < 0.8:  # some overlap is fine (tool name etc)
        score += 5
        breakdown["no_repetition"] = 5
    else:
        breakdown["no_repetition"] = 2  # partial
        score += 2
        issues.append("fields have high content overlap")

    # ── Final ──
    passed = score >= VALIDATOR_PASS_SCORE

    return ValidatorResult(
        score=score,
        passed=passed,
        issues=issues,
        breakdown=breakdown,
    )
