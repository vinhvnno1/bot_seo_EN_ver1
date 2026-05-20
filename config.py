"""
Cấu hình pipeline. Tách riêng để dễ chỉnh mà không động vào logic.
"""
import os

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

# ============================================================
# PROMPT TEMPLATE
# ============================================================
# Đây là phần bạn sẽ điền sau. Các placeholder {name}, {url} sẽ được thay bằng giá trị thật.
# Hãy viết prompt rõ ràng, yêu cầu Gemini trả về đúng format bạn cần.

PROMPT_TEMPLATE = """Role: Expert Tech Reviewer and AI Content Creator with strict anti-hallucination discipline.
Access the link to retrieve the necessary details.

name: {name}
url: {url}

CRITICAL ANTI-HALLUCINATION RULES (HIGHEST PRIORITY)

1. DO NOT fabricate ANY of the following:
   - Pricing numbers, plan names, or tier limits
   - Feature names or technical specifications
   - Company information, founding date, or funding
   - User counts, market share, or statistics
   - Competitor feature comparisons
   - URLs, integrations, or partnership claims
2. SOURCE REQUIREMENT:
   - Only state facts you are HIGHLY CONFIDENT about from your training data.
   - If the tool was released or significantly updated after your knowledge cutoff, you MUST say so.
   - If you do not know the current pricing, write: "Pricing not verified — please check the official website" instead of guessing.

3. UNCERTAINTY HANDLING:
   - For every factual claim, internally classify it as: [VERIFIED] / [LIKELY] / [UNKNOWN].
   - Only include [VERIFIED] and [LIKELY] claims in the output.
   - Replace any [UNKNOWN] claim with a clear disclaimer (e.g., "exact figure not publicly disclosed").

4. NO INVENTED COMPETITORS:
   - Only compare with real, well-known competitors in the same category.
   - Do NOT invent feature differences. If unsure, describe positioning at a general level.

5. IF THE TOOL DOES NOT EXIST or you have no reliable information:
   - Do NOT generate content.
   - Return this JSON instead:
     {{"error": "Insufficient verified information about [Tool Name]. Please provide official sources or choose a different tool."}}
CONTENT REQUIREMENTS
1. Language: English only.
2. Tone: Objective, factual, neutral. No marketing fluff, no superlatives ("the best", "revolutionary", "ultimate").
3. shortDescription (50-160 characters): 
   Format: "[Tool Name] is an [AI type] that helps [target audience] [solve a specific problem]"
   Must be factually accurate, not aspirational.
4. description (300-800 words), must include these sections:
   - What can [Tool Name] do? → Only documented, real use cases.
   - Who is it for? → Defined target audience based on actual product positioning.
   - Pricing → Must include a disclaimer: "Pricing as of [last known date] — verify on official site." If unknown, state so explicitly.
   - Realistic Pros and Cons → Cons are mandatory; do not soften them.
   - Competitor Comparison → 2-3 real competitors. Compare only verifiable positioning, not made-up features.
   - When to use and when NOT to use → Practical, honest limitations.

OUTPUT FORMAT (STRICT)
Return ONLY a valid JSON object. No text before or after. Schema:
{{
  "tool_name": "[Tool Name]",
  "shortDescription": "...",
  "description": {{
    "content_long": "Full combined text of all sections...",
    "sections": [
      {{"heading": "What can this tool do?", "body": "..."}},
      {{"heading": "Who is it for?", "body": "..."}},
      {{"heading": "Pricing", "body": "..."}},
      {{"heading": "Realistic Pros and Cons", "body": "..."}},
      {{"heading": "Competitor Comparison", "body": "..."}},
      {{"heading": "When to use and when NOT to use", "body": "..."}}
    ]
  }},
  "metadata": {{
    "word_count": 550,
    "language": "en",
    "last_updated": "2026-05-11",
    "confidence_level": "high | medium | low",
    "knowledge_cutoff_warning": "true | false",
    "unverified_fields": ["pricing", "..."]
  }}
}}
"""

# ============================================================
# GEMINI URL & MODEL
# ============================================================
GEMINI_URL = "https://gemini.google.com/app"
MODEL_NAME = "Pro"  # Tên hiển thị trên UI để click chọn

# ============================================================
# TIMING (giây)
# ============================================================
PAGE_LOAD_TIMEOUT = 60          # Chờ trang load
LOGIN_WAIT_TIMEOUT = 300        # Chờ user login lần đầu (5 phút)
RESPONSE_MAX_WAIT = 180         # Chờ tối đa cho 1 response (3 phút)
STABLE_CHECK_INTERVAL = 1.0     # Kiểm tra DOM mỗi N giây
STABLE_REQUIRED_SECONDS = 3.0   # Response coi là xong nếu không đổi trong N giây
DELAY_BETWEEN_PROMPTS = 5       # Nghỉ giữa các prompt (tránh rate limit + giống người thật)

# ============================================================
# SELECTORS (Gemini web UI - có thể thay đổi khi Google update)
# Đặt nhiều selector dự phòng, code sẽ thử từng cái
# ============================================================
SELECTORS = {
    # Khung nhập prompt - Gemini dùng contenteditable div
    "input_box": [
        'div.ql-editor[contenteditable="true"]',
        'rich-textarea div[contenteditable="true"]',
        'div[contenteditable="true"][role="textbox"]',
    ],
    # Nút gửi
    "send_button": [
        'button[aria-label*="Send" i]',
        'button[aria-label*="Gửi" i]',
        'button.send-button',
    ],
    # Nút Stop generating (xuất hiện khi đang stream)
    "stop_button": [
        'button[aria-label*="Stop" i]',
        'button[aria-label*="Dừng" i]',
        'button.stop',
    ],
    # Container chứa response của model (lấy cái cuối cùng = response mới nhất)
    "response_container": [
        'message-content',
        'model-response message-content',
        '[data-test-id="response-container"]',
    ],
    # Dropdown chọn model
    "model_selector": [
        'button[class*="bard-mode-menu-button"]',
        'button[data-test-id="bard-mode-menu-button"]',
        'button[aria-label*="model" i]',
    ],
    # Nút Tạo lại (Regenerate)
    "regenerate_button": [
        'mat-icon.refresh-icon',
        'mat-icon[fonticon="refresh"]',
        'mat-icon[data-mat-icon-name="refresh"]',
        'button:has(mat-icon.refresh-icon)',
        'button[aria-label*="Regenerate" i]',
        'button[aria-label*="Tạo lại" i]',
        'button[mattooltip*="Regenerate" i]',
        'button[mattooltip*="Tạo lại" i]',
        'button:has-text("Tạo lại bản nháp")',
        'button:has-text("Regenerate draft")',
    ],
}

# ============================================================
# PATHS
# ============================================================
INPUT_FILE = os.path.join(BASE_DIR, "missing_periods_report - missing_periods_report.csv")
OUTPUT_FILE = os.path.join(BASE_DIR, "output", "results_test.json")
BROWSER_DATA_DIR = os.path.join(BASE_DIR, "browser_data")  # Lưu session login persistent
