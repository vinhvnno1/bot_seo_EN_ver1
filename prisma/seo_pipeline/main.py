"""
main.py — Pipeline Orchestrator.

Modes:
  --baseline     Score existing data only (no AI)
  --test N       Process N tools with AI (default: 5)
  --full         Process all tools

Output: JSON files in seo_pipeline/output/
"""

from __future__ import annotations
import argparse
import json
import time
import sys
from datetime import datetime
from pathlib import Path

from config import log, OUTPUT_DIR, GEMINI_MODEL, MAX_RETRY, VALIDATOR_PASS_SCORE
from models import ToolInput, SEOContent, PipelineResult
from data_loader import load_tools
from keyword_mapper import get_primary_keyword, get_lsi_keywords
from gate1_input_check import check_input_quality
from gate2_validator import validate
from ai_engine import generate_content
from baseline import score_existing


def process_tool(tool: ToolInput) -> PipelineResult | None:
    """Process a single tool through the pipeline."""

    # ── Gate 1: Input Quality ──
    iq_score, iq_pass, iq_issues = check_input_quality(tool)
    if not iq_pass:
        log.warning("⛔ Gate1 REJECT: %s — %s", tool.name, iq_issues)
        return None

    # ── Keyword Lookup ──
    primary_kw = get_primary_keyword(tool)
    lsi_kws = get_lsi_keywords(tool)
    log.debug("  Keywords: %s | LSI: %s", primary_kw, lsi_kws)

    # ── AI Generation + Gate 2 Validation Loop ──
    best_content: SEOContent | None = None
    best_score = 0
    best_issues: list[str] = []
    retry_count = 0
    fail_reasons: list[str] | None = None

    for attempt in range(1 + MAX_RETRY):
        # Generate
        content = generate_content(tool, primary_kw, lsi_kws, fail_reasons)
        if content is None:
            log.warning("  AI returned None (attempt %d)", attempt + 1)
            retry_count += 1
            time.sleep(2)  # rate limit buffer
            continue

        # Validate
        vr = validate(content, tool, primary_kw)
        log.info(
            "  [%s] Attempt %d → Score: %d/100 %s",
            tool.name, attempt + 1, vr.score,
            "✓ PASS" if vr.passed else "✗ FAIL"
        )

        if vr.score > best_score:
            best_content = content
            best_score = vr.score
            best_issues = vr.issues

        if vr.passed:
            break

        # Prepare retry with fail reasons
        fail_reasons = vr.issues
        retry_count += 1
        time.sleep(1)  # rate limit

    if best_content is None:
        log.error("⛔ All attempts failed for: %s", tool.name)
        return None

    # ── Build Result ──
    result = PipelineResult(
        tool_id=tool.id,
        tool_name=tool.name,
        tool_slug=tool.slug,
        seo_content=best_content,
        input_quality_score=iq_score,
        validator_score=best_score,
        validator_issues=best_issues,
        retry_count=retry_count,
        model_name=GEMINI_MODEL,
        created_at=datetime.utcnow(),
        original_whatIs=tool.whatIs,
        original_shortDesc=tool.shortDesc,
        original_description=tool.description[:500],  # truncate for readability
    )

    return result


def run_pipeline(tools: list[ToolInput]) -> list[PipelineResult]:
    """Run pipeline on a list of tools."""
    results: list[PipelineResult] = []
    skipped = 0
    failed = 0
    start = time.time()

    log.info("=" * 60)
    log.info("🚀 PIPELINE START — %d tools", len(tools))
    log.info("=" * 60)

    for i, tool in enumerate(tools, 1):
        log.info("─" * 40)
        log.info("[%d/%d] Processing: %s", i, len(tools), tool.name)

        result = process_tool(tool)

        if result is None:
            failed += 1
            continue

        if result.validator_score < VALIDATOR_PASS_SCORE:
            log.warning("  ⚠ Best score %d < %d — keeping anyway (best effort)",
                        result.validator_score, VALIDATOR_PASS_SCORE)

        results.append(result)

        # Rate limit: Gemini free tier = 15 RPM
        if i < len(tools):
            time.sleep(4)  # ~15 calls/min safety margin

    elapsed = time.time() - start

    # ── Summary ──
    log.info("=" * 60)
    log.info("✅ PIPELINE COMPLETE")
    log.info("=" * 60)
    log.info("  Total tools:   %d", len(tools))
    log.info("  Processed:     %d", len(results))
    log.info("  Failed/Skip:   %d", failed)
    log.info("  Time:          %.1fs", elapsed)
    if results:
        avg = sum(r.validator_score for r in results) / len(results)
        log.info("  Avg score:     %.1f / 100", avg)
        log.info("  Pass rate:     %d/%d (%.0f%%)",
                 sum(1 for r in results if r.validator_score >= VALIDATOR_PASS_SCORE),
                 len(results),
                 100 * sum(1 for r in results if r.validator_score >= VALIDATOR_PASS_SCORE) / len(results))

    return results


def save_results(results: list[PipelineResult], filename: str = "pipeline_output.json"):
    """Save results to JSON."""
    output_path = OUTPUT_DIR / filename
    data = [r.model_dump(mode="json") for r in results]

    with open(output_path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2, default=str)

    log.info("💾 Saved %d results to: %s", len(results), output_path)
    return output_path


def main():
    parser = argparse.ArgumentParser(description="SEO Content Pipeline")
    parser.add_argument("--baseline", action="store_true",
                        help="Score existing data only (no AI calls)")
    parser.add_argument("--test", type=int, default=0, metavar="N",
                        help="Process N tools as test run (default: 5)")
    parser.add_argument("--full", action="store_true",
                        help="Process ALL tools")
    parser.add_argument("--offset", type=int, default=0,
                        help="Start from tool index N")
    args = parser.parse_args()

    # Load data
    tools = load_tools()

    if args.baseline:
        # ── Baseline mode: score existing data ──
        score_existing(tools, sample_size=20)
        return

    if args.full:
        target_tools = tools[args.offset:]
    elif args.test > 0:
        target_tools = tools[args.offset:args.offset + args.test]
    else:
        # Default: test with 5
        target_tools = tools[:5]
        log.info("No mode specified. Defaulting to --test 5")

    if not target_tools:
        log.error("No tools to process!")
        return

    # ── Run pipeline ──
    results = run_pipeline(target_tools)

    if results:
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        save_results(results, f"output_{timestamp}.json")

        # Also save a comparison report
        comparison = []
        for r in results:
            comparison.append({
                "tool": r.tool_name,
                "score": r.validator_score,
                "retries": r.retry_count,
                "issues": r.validator_issues,
                "BEFORE": {
                    "whatIs": r.original_whatIs,
                    "shortDesc": r.original_shortDesc,
                },
                "AFTER": {
                    "whatIs": r.seo_content.whatIs,
                    "shortDesc": r.seo_content.shortDesc,
                    "description": r.seo_content.description,
                },
            })
        comp_path = OUTPUT_DIR / f"comparison_{timestamp}.json"
        with open(comp_path, "w", encoding="utf-8") as f:
            json.dump(comparison, f, ensure_ascii=False, indent=2)
        log.info("📊 Comparison: %s", comp_path)


if __name__ == "__main__":
    main()
