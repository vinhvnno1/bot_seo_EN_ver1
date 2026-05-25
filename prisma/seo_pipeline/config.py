"""
config.py — Centralized configuration module.

Loads environment variables, API keys, and SEO thresholds.
"""

import os
import logging
from pathlib import Path
from dotenv import load_dotenv

# ── Load .env ──────────────────────────────────────────────────────────
load_dotenv(dotenv_path=Path(__file__).parent / ".env")

# ── Logging ────────────────────────────────────────────────────────────
LOG_LEVEL = os.getenv("LOG_LEVEL", "INFO").upper()
logging.basicConfig(
    level=getattr(logging, LOG_LEVEL, logging.INFO),
    format="%(asctime)s │ %(levelname)-7s │ %(name)s │ %(message)s",
    datefmt="%H:%M:%S",
)
log = logging.getLogger("seo_pipeline")

# ── API Keys ───────────────────────────────────────────────────────────
GOOGLE_AI_API_KEY: str = os.getenv("GOOGLE_AI_API_KEY", "")

# ── Model Config ───────────────────────────────────────────────────────
GEMINI_MODEL: str = os.getenv("GEMINI_MODEL", "gemini-2.0-flash")

# ── Paths ──────────────────────────────────────────────────────────────
PROJECT_DIR = Path(__file__).parent
DATA_DIR = PROJECT_DIR.parent                     # prisma/
INPUT_FILE = DATA_DIR / "tool_en_data.json"
OUTPUT_DIR = PROJECT_DIR / "output"
OUTPUT_DIR.mkdir(exist_ok=True)

# ── SEO Thresholds ─────────────────────────────────────────────────────
WHATIS_MIN_WORDS = int(os.getenv("WHATIS_MIN_WORDS", "10"))
WHATIS_MAX_WORDS = int(os.getenv("WHATIS_MAX_WORDS", "18"))

SHORTDESC_MIN_CHARS = int(os.getenv("SHORTDESC_MIN_CHARS", "150"))
SHORTDESC_MAX_CHARS = int(os.getenv("SHORTDESC_MAX_CHARS", "160"))

DESCRIP_MIN_SENTENCES = int(os.getenv("DESCRIP_MIN_SENTENCES", "2"))
DESCRIP_MAX_SENTENCES = int(os.getenv("DESCRIP_MAX_SENTENCES", "3"))
DESCRIP_WORDS_PER_SENT_MIN = int(os.getenv("DESCRIP_WORDS_PER_SENT_MIN", "15"))
DESCRIP_WORDS_PER_SENT_MAX = int(os.getenv("DESCRIP_WORDS_PER_SENT_MAX", "30"))

# ── Pipeline Control ───────────────────────────────────────────────────
VALIDATOR_PASS_SCORE = int(os.getenv("VALIDATOR_PASS_SCORE", "70"))
MAX_RETRY = int(os.getenv("MAX_RETRY", "2"))
BATCH_SIZE = int(os.getenv("BATCH_SIZE", "5"))     # test: nhỏ

# ── Blacklisted Words ─────────────────────────────────────────────────
BLACKLIST_WORDS = [
    "revolutionary", "cutting-edge", "game-changer", "state-of-the-art",
    "unparalleled", "groundbreaking", "best-in-class", "world-class",
    "next-generation", "paradigm-shifting", "disruptive", "unmatched",
    "seamlessly", "effortlessly", "unprecedented",
]
