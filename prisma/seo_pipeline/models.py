"""
models.py — Pydantic schemas for pipeline data flow.
"""

from __future__ import annotations
from datetime import datetime
from pydantic import BaseModel, Field


class SEOContent(BaseModel):
    """AI-generated SEO content — 3 core fields."""
    whatIs: str = Field(..., description="10-18 words. Starts with tool name.")
    shortDesc: str = Field(..., description="150-160 characters. Complete sentence.")
    description: str = Field(..., description="2-3 sentences, 15-30 words each.")


class ToolInput(BaseModel):
    """Input data fed into the pipeline."""
    id: str
    name: str
    slug: str
    url: str | None = None
    description: str = ""        # raw description
    shortDesc: str = ""          # existing shortDesc
    whatIs: str | None = None    # existing whatIs
    coreFeatures: list[str] = Field(default_factory=list)
    useCases: list[str] = Field(default_factory=list)


class ValidatorResult(BaseModel):
    """Output from Gate 2 validator."""
    score: int = 0               # 0-100
    passed: bool = False
    issues: list[str] = Field(default_factory=list)
    breakdown: dict[str, int] = Field(default_factory=dict)


class PipelineResult(BaseModel):
    """Final output record, saved to JSON."""
    tool_id: str
    tool_name: str
    tool_slug: str
    # ── Generated content ──
    seo_content: SEOContent
    # ── Metadata ──
    input_quality_score: float = 0.0
    validator_score: int = 0
    validator_issues: list[str] = Field(default_factory=list)
    retry_count: int = 0
    model_name: str = ""
    created_at: datetime = Field(default_factory=datetime.utcnow)
    # ── Original (for comparison) ──
    original_whatIs: str | None = None
    original_shortDesc: str = ""
    original_description: str = ""
