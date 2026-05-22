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

PROMPT_TEMPLATE = """Role:Bạn là content editor cho AI tools directory, đối tượng độc giả là người dùng phổ thông đổ tuổi từ 18 đến dước 35 tuôi,
có kỷ luật chống bịa thông tin (anti-hallucination) nghiêm ngặt.
Truy cập đường link dưới đây để lấy thông tin cần thiết.

name: {name}
url: {url}

--- NGỮ CẢNH THAM KHẢO (thông tin gốc bằng tiếng Anh, dùng làm cơ sở để viết lại bằng tiếng Việt, KHÔNG dịch máy móc) ---
Mô tả ngắn: {short_desc}
Giới thiệu: {what_is}
Mô tả chi tiết: {description_en}
Hướng dẫn sử dụng: {how_to_use}
Tính năng chính: {core_features}
Trường hợp sử dụng: {use_cases}
--- HẾT NGỮ CẢNH ---

==================================================
NGUYÊN TẮC CHỐNG BỊA THÔNG TIN (ƯU TIÊN CAO NHẤT)
==================================================

1. TUYỆT ĐỐI KHÔNG bịa ra bất kỳ thông tin nào sau đây:
  
   - Tên tính năng hoặc thông số kỹ thuật
   - Thông tin công ty, ngày thành lập, vốn đầu tư
   - Số lượng người dùng, thị phần, số liệu thống kê
   - So sánh tính năng với đối thủ
   - URL, tích hợp, hay quan hệ đối tác

2. YÊU CẦU VỀ NGUỒN:
   - Chỉ nêu những điều bạn THỰC SỰ CHẮC CHẮN từ dữ liệu của mình.
   - Nếu công cụ ra mắt hoặc được cập nhật lớn SAU thời điểm dữ liệu của bạn, hãy nói rõ điều đó.
   - Nếu không biết giá hiện tại, viết: "Giá chưa được xác minh — vui lòng kiểm tra trên trang web chính thức" thay vì đoán.

3. XỬ LÝ KHI KHÔNG CHẮC CHẮN:
   - Với mỗi thông tin, tự phân loại trong đầu: [CHẮC CHẮN] / [CÓ THỂ ĐÚNG] / [KHÔNG RÕ].
   - Chỉ đưa vào output những thông tin [CHẮC CHẮN] và [CÓ THỂ ĐÚNG].
   - Thay mọi thông tin [KHÔNG RÕ] bằng một câu nói rõ là chưa rõ (ví dụ: "con số cụ thể chưa được công bố").

4. KHÔNG BỊA RA ĐỐI THỦ:
   - Chỉ so sánh với những đối thủ có thật, được nhiều người biết, trong cùng lĩnh vực.
   - Không bịa ra điểm khác biệt về tính năng. Nếu không chắc, chỉ mô tả định vị ở mức chung chung.

5. NẾU CÔNG CỤ KHÔNG TỒN TẠI hoặc bạn không có thông tin đáng tin cậy:
   - KHÔNG tạo nội dung.
   - Trả về JSON này thay thế:
     {{"error": "Không đủ thông tin xác minh về [Tên công cụ]. Vui lòng cung cấp nguồn chính thức hoặc chọn công cụ khác."}}

==================================================
YÊU CẦU NỘI DUNG
==================================================

NGÔN NGỮ: Toàn bộ output bằng tiếng Việt.

GIỌNG VĂN CHUNG (áp dụng cho mọi phần):
   - sắc bén có chiều sâu
   -có cá tính riêng
   - chuyên nghiệp nhừng vẫn gần gủi dễ hiểu
   - Hiện đại và Tự nhiên (Modern & Natural)
   - Mỗi câu nói một ý rõ ràng. Tránh câu dài lê thê nhồi nhiều ý.
   - Ưu tiên từ ngữ đời thường, thông dụng
   - Khi buộc phải dùng thuật ngữ kỹ thuật, giải thích ngắn gọn ngay sau đó.
   - Khách quan, trung thực. Không dùng từ tâng bốc ("tuyệt vời", "đột phá", "hàng đầu", "số một").
   - Đọc lên phải thấy trôi chảy, tự nhiên như người Việt nói chuyện.

Markdown
==================================================
QUY TẮC NHẤN MẠNH (HIGHLIGHTING BẰNG MARKDOWN)
==================================================
Để người dùng dễ dàng đọc lướt (scan) và nắm bắt ý chính, BẮT BUỘC sử dụng định dạng Markdown một cách có chủ đích theo quy tắc sau:

1. DÙNG **IN ĐẬM** (`**từ khóa**`) cho:
   - Tên công cụ (chỉ in đậm ở lần xuất hiện đầu tiên trong mỗi phần).
   - Số liệu, thông số thực tế hoặc giới hạn (VD: **hơn 800 giọng đọc**, **miễn phí 5 dự án**, **xuất video 720p**).
   - Tên nền tảng tích hợp cốt lõi (VD: kết nối trực tiếp với **Google Sheets**, lưu trữ qua **Airtable**).
   - Điểm khác biệt lớn nhất hoặc rào cản lớn nhất (VD: "chỉ dành cho **môi trường doanh nghiệp**", "không hỗ trợ **tiếng Việt**").

2. DÙNG *IN NGHIÊNG* (`*từ khóa*`) cho:
   - Các lưu ý phụ hoặc điều kiện mềm (VD: *không yêu cầu tạo tài khoản*, *cần xác minh email*).
   - Tên thuật ngữ tiếng Anh gốc nằm trong ngoặc đơn (VD: quá trình nhận diện ký tự quang học (*OCR*)).

3. DÙNG KÝ TỰ CODE (`` `từ khóa` ``) cho:
   - Tên định dạng file (VD: `PDF`, `MP4`, `CSV`).
   - Phím tắt, hàm, hoặc dòng lệnh.

4. TUYỆT ĐỐI TRÁNH (Lỗi thường gặp):
   - KHÔNG in đậm toàn bộ một câu hoặc một mệnh đề dài (chỉ in đậm cụm từ cốt lõi dưới 5 chữ).
   - KHÔNG in đậm các tính từ khen ngợi vô nghĩa (VD: không in đậm "rất nhanh", "giao diện đẹp", "dễ sử d

--------------------------------------------------

1. shortDescription (dưới 25 từ):
Mô tả ngắn, tập trung vào outcome
sau khi đọc người dùng se biết được ngay công cụ ấy giúp củ thể việc gì
đinh dạng đầu ra 
{{Tên công cụ}} + {{nội dung}}
**TỰ KIỂM TRA (Self-Check):**
TUYỆT ĐỐI KHÔNG: lặp lại cơ chế hoạt động, KHÔNG dùng thuật ngữ kỹ thuật.

--------------------------------------------------

2. whatis (50-70 từ):
   Giải thích công cụ này LÀ GÌ bằng ngôn ngữ đời thường, như đang kể cho một người bạn chưa từng nghe đến nó.
   Trả lời đơn giản: "Đây là cái gì và nó làm được gì?"

   - Nói rõ đây là loại công cụ gì bằng từ bình dân (ví dụ "công cụ tạo video bằng AI", thay vì cách diễn đạt nặng thuật ngữ).
   - Mô tả bạn đưa vào cái gì và nhận lại cái gì, theo cách ai cũng hình dung được
     (ví dụ: "bạn nhập một đoạn văn bản, nó tự tạo ra video có người dẫn ảo đọc nội dung đó").
   - Chỉ mô tả, không đánh giá, không so sánh, không "bán hàng". Chỉ vẽ ra một bức tranh rõ ràng.
   - Tránh thuật ngữ khó ("mô hình ngôn ngữ lớn", "kiến trúc transformer", "API"). Nếu buộc phải dùng, giải thích bằng vài từ đơn giản.

--------------------------------------------------

3. description ( ):
   Một bài đánh giá, Giả định người đọc đã biết công cụ LÀ GÌ qua phần `whatis`.
   độ dài có thể doa động từ 60- 100 từ tùy thuộc vào nội dung thực tế tính năng
   Việc của bạn ở đây là đưa ra NHẬN ĐỊNH: dùng có đáng không, làm tốt đến đâu, hợp với ai?
Quy tắc highlight — áp dụng cho description, whatIs, howToUse:

Highlight chỉ dùng cho 4 loại thông tin:

| Kiểu | Vai trò |
|---|---|
| `**bold**` | Thứ người đọc cần nhớ |
| `*italic*` | Giải thích phụ / lưu ý mềm |
| `` `code` `` | Thuật ngữ kỹ thuật / command / format file |
| Không highlight | Narrative bình thường |

**Bold** `**bold**` — dùng để người đọc scan qua vẫn bắt được các điểm quan trọng:
- Tên tool (lần đầu xuất hiện trong mỗi đoạn/field)
- Số liệu và thông số quan trọng (hơn 800 giọng, hơn 5.000 người dẫn trò, hơn 30 nền tảng...)
- Tên chuẩn kỹ thuật cần nhớ (HIPAA, WCAG, SOC2)
- Tên platform/dependency cốt lõi (Google Sheets hoặc Airtable, Vectara)
- Khái niệm phân biệt quan trọng của tool — tên tính năng đặc trưng khi xuất hiện lần đầu trong đoạn (ví dụ: "chơi qua tin nhắn" khi giới thiệu tính năng này)
- Điều kiện giới hạn quan trọng trong đoạn honest assessment: cụm từ chỉ ra khi nào tool không phù hợp (ví dụ: "nội dung sáng tạo cần màu sắc cá nhân", "cô lập hoàn toàn ở cấp hệ điều hành")
- Mục tiêu: mỗi đoạn có ít nhất 1 điểm bold để người scan không bỏ sót ý chính

**Không bold** các trường hợp sau:
- Cả mệnh đề dài: "hệ thống quản lý nội dung truyền thống vẫn linh hoạt hơn", "Toàn bộ xử lý diễn ra cục bộ"
- Tính từ mô tả thông thường: "cấu trúc rõ ràng", "không cần thay đổi"
- Liệt kê platform/format thứ yếu: "macOS, iOS, Windows và Android", "video, giọng nói, văn bản và ảnh"

*Italic* `*italic*` — chỉ dùng cho:
- Lưu ý mềm, điều kiện phụ trong howToUse: *"không cần tài khoản hay cấu hình gì sau khi cài"*
- Ghi chú nhẹ không phải ý chính: *"nhất là khi người chỉnh sửa không có nền tảng kỹ thuật"*
- Không dùng italic cho toàn câu hay ý chính
- Không dùng italic để giải thích thuật ngữ — dùng ngoặc đơn thường: *(hệ thống quản lý nội dung)*

`` `code` `` — chỉ dùng cho:
- Ký tự kỹ thuật / command: `//`, `SSML`
- Tên định dạng file: `TXT`, `DOC`, `PDF`, `MP3`, `WAV`
- Tên ngôn ngữ/cú pháp kỹ thuật khi dùng như command: `SQL`, `HTML+CSS`
- Không dùng code cho tên công nghệ khi dùng như danh từ thông thường trong câu narrative (CSS viết tắt của "Cascading Style Sheets" → không cần code khi đề cập tên gọi)
   Cần nói được (đừng liệt kê khô khan):
   - Kết quả thực tế người dùng nhận được, thật cụ thể (ví dụ: "rút ngắn việc dựng video từ vài giờ xuống vài phút"). Cụ thể, không nói chung chung.
   - 1-2 điểm mạnh có thật (bỏ qua kiểu khen sáo rỗng như "dễ dùng").
   - Định vị nhanh so với 1-2 đối thủ có thật, và công cụ này hợp nhất với ai.

   Không được:
   - dùng từ nó để gỏi tên công cụ.
   - nói dến nhược điểm công cụ
   - mở đầu câu bằng : tóm tăt ngắn gọn..., hay điểm ăn tiền nhất ...
   - Giải thích lại công cụ là gì hay hoạt động ra sao — phần đó đã có trong `whatis`.
   - Nhắc đến giá, gói cước hay chi phí.
   - Dùng từ ngữ quảng cáo.
   - Bịa ra so sánh hoặc số liệu — chỉ nêu những gì bạn chắc chắn.

   Giọng văn: như một người bạn đã dùng thử rồi nói thẳng cho bạn nghe — ngắn gọn, gần gũi, đi vào trọng tâm ngay câu đầu tiên.

--------------------------------------------------

4. howToUse (40-70 từ):
   Mục tiêu:
Mô tả workflow sử dụng thực tế.
hay lưu ý những điểm cần chú ý khi dùng thực tế nếu có
Format:
- workflow đơn giản → đoạn văn
- workflow nhiều bước → numbered list

Rules:
- mỗi bước = một action
- có action + result
- cụ thể người dùng làm gì
- không viết mơ hồ kiểu “cấu hình”, “thiết lập”
_không lặp ý giữa các bước


--------------------------------------------------

5. coreFeatures (danh sách chuỗi):
   3-7 tính năng cốt lõi của công cụ. Mỗi tính năng viết thành một cụm ngắn gọn, dễ hiểu.

6. useCases (danh sách chuỗi):
   3-5 tình huống chính người ta dùng công cụ này để làm gì. Diễn đạt theo góc nhìn người dùng.

7. faq (danh sách object):
   2-3 câu hỏi thường gặp, kèm câu trả lời rõ ràng, đi thẳng vào trọng tâm. Viết câu hỏi như cách người dùng thật sẽ hỏi.

==================================================
ĐỊNH DẠNG OUTPUT (BẮT BUỘC)
==================================================
Chỉ trả về một object JSON hợp lệ. Không có chữ nào trước hoặc sau nó.
Mỗi giá trị chuỗi viết bằng tiếng Việt tự nhiên. Nếu trong chuỗi cần xuống dòng, dùng "\\n".

Cấu trúc:
{{
  "tool_name": "[Tên công cụ]",
  "shortDescription": "...",
  "whatis": "...",
  "description": "...",
  "howToUse": "...",
  "coreFeatures": [
    "Tính năng 1...",
    "Tính năng 2..."
  ],
  "useCases": [
    "Trường hợp dùng 1...",
    "Trường hợp dùng 2..."
  ],
  "faq": [
    {{"question": "...", "answer": "..."}},
    {{"question": "...", "answer": "..."}}
  ]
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
DRAFTS_COUNT = 3                # Số phiên bản AI tạo trong cùng 1 response

# Prompt gửi sau khi AI trả về đủ phiên bản — yêu cầu AI chọn bản tốt nhất
SELECT_BEST_PROMPT = (
    "Bạn vừa tạo {count} phiên bản JSON khác nhau cho cùng một công cụ ở trên.\n"
    "Hãy đọc lại TẤT CẢ {count} phiên bản và chọn ra phiên bản TỐT NHẤT theo tiêu chí:\n"
    "1. Ngôn ngữ tự nhiên, gần gũi, trôi chảy nhất\n"
    "2. Thông tin chính xác, không có dữ liệu bịa đặt\n"
    "3. Đầy đủ tất cả trường bắt buộc: shortDescription, whatis, description, howToUse, "
    "coreFeatures, useCases, faq\n"
    "4. Nội dung phù hợp nhất với mục tiêu SEO\n\n"
    "Chỉ trả về DUY NHẤT object JSON của phiên bản được chọn. "
    "Không viết giải thích, không thêm bất kỳ text nào khác ngoài JSON."
)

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

# ============================================================
# DATABASE CONFIGURATION
# ============================================================
DATABASE_URL = "postgresql://postgres:8989@localhost:5432/new_db?schema=public"
DIRECT_URL = "postgresql://postgres:8989@localhost:5432/new_db?schema=public"
LOCALE = "vi"

