"""
baseline.py — Score existing data to establish a baseline.

Runs the validator against CURRENT data (before AI rewrite)
to measure improvement.
"""

from __future__ import annotations
import json
import random
from pathlib import Path

from config import log, OUTPUT_DIR
from models import ToolInput, SEOContent
from gate2_validator import validate
from keyword_mapper import get_primary_keyword


def score_existing(tools: list[ToolInput], sample_size: int = 20, seed: int = 42) -> dict:
    """
    Score a random sample of existing content using the same validator.
    Returns summary stats.
    """
    random.seed(seed)
    sample = random.sample(tools, min(sample_size, len(tools)))

    results = []
    total_score = 0

    for tool in sample:
        # Build SEOContent from existing data
        existing = SEOContent(
            whatIs=tool.whatIs or "",
            shortDesc=tool.shortDesc or "",
            description=tool.description or "",
        )
        primary_kw = get_primary_keyword(tool)
        vr = validate(existing, tool, primary_kw)

        results.append({
            "name": tool.name,
            "score": vr.score,
            "issues": vr.issues,
            "breakdown": vr.breakdown,
            "whatIs_words": len((tool.whatIs or "").split()),
            "shortDesc_chars": len(tool.shortDesc),
            "desc_chars": len(tool.description),
        })
        total_score += vr.score

    avg_score = total_score / max(len(results), 1)

    # Common issues
    all_issues: list[str] = []
    for r in results:
        all_issues.extend(r["issues"])

    issue_counts: dict[str, int] = {}
    for issue in all_issues:
        # Normalize issue text (take first part before colon)
        key = issue.split(":")[0].strip() if ":" in issue else issue
        issue_counts[key] = issue_counts.get(key, 0) + 1

    top_issues = sorted(issue_counts.items(), key=lambda x: -x[1])[:10]

    summary = {
        "sample_size": len(results),
        "average_score": round(avg_score, 1),
        "min_score": min(r["score"] for r in results),
        "max_score": max(r["score"] for r in results),
        "top_issues": dict(top_issues),
        "records": results,
    }

    # Save baseline report
    baseline_path = OUTPUT_DIR / "baseline_report.json"
    with open(baseline_path, "w", encoding="utf-8") as f:
        json.dump(summary, f, ensure_ascii=False, indent=2, default=str)

    log.info("=" * 60)
    log.info("BASELINE REPORT")
    log.info("=" * 60)
    log.info("  Sample size:   %d", summary["sample_size"])
    log.info("  Average score: %.1f / 100", summary["average_score"])
    log.info("  Min / Max:     %d / %d", summary["min_score"], summary["max_score"])
    log.info("  Top issues:")
    for issue, count in top_issues[:5]:
        log.info("    [%d×] %s", count, issue)
    log.info("=" * 60)
    log.info("  Saved: %s", baseline_path)

    return summary
