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

PROMPT_TEMPLATE = """Role: Bạn là một reviewer công nghệ giàu kinh nghiệm, viết nội dung cho người dùng phổ thông và có kỷ luật chống bịa thông tin (anti-hallucination) nghiêm ngặt.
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
   - Con số giá, tên gói cước, giới hạn của từng gói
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
   - Viết như đang trò chuyện với một người bạn, không phải đọc tờ rơi quảng cáo.
   - Mỗi câu nói một ý rõ ràng. Tránh câu dài lê thê nhồi nhiều ý.
   - Ưu tiên từ ngữ đời thường. Khi buộc phải dùng thuật ngữ kỹ thuật, giải thích ngắn gọn ngay sau đó.
   - Khách quan, trung thực. Không dùng từ tâng bốc ("tuyệt vời", "đột phá", "hàng đầu", "số một").
   - Đọc lên phải thấy trôi chảy, tự nhiên như người Việt nói chuyện.
Requirements:

--------------------------------------------------

1. shortDescription (7-10 từ):

shortDesc
Mục tiêu:
Người dùng đọc 1 lần, hiểu ngay tool làm gì — không cần đọc thêm.

Format:
- 1 câu
- 10–16 từ
- Không có dấu chấm cuối

Cần có:
- capability người dùng nhận được (không phải cơ chế tool xử lý bên trong)
- context đủ để phân biệt với tool cùng loại
- người đọc phải hiểu họ làm được gì, không cần đoán

Không:
- thông số kỹ thuật cụ thể (800+, 90+, tên nhà cung cấp, tên chuẩn)
- cách kích hoạt hay cú pháp (bằng `//`, bằng phím tắt)
- benefit chung chung ("hiệu quả hơn", "dễ dàng hơn")
- pricing, CTA, speed claim
- mơ hồ: "tối ưu X", "quản lý Y" không nói rõ làm gì với X/Y
- động từ mô tả hành động của tool thay vì outcome người dùng: "Viết lại câu hỏi thành...", "Trích xuất X từ Y bằng cách Z"

Phân biệt capability vs cơ chế:
- Cơ chế (KHÔNG dùng trong shortDesc): "Viết lại câu hỏi thành truy vấn Google tối ưu", "Chuyển văn bản thành file âm thanh"
- Capability (NÊN dùng): "Tìm kiếm Google chính xác hơn bằng câu hỏi tự nhiên", "Tạo voice-over từ văn bản và cập nhật lại khi sửa nội dung"
Câu hỏi kiểm tra: "Người dùng *làm được gì* với tool này?" — câu trả lời phải có trong shortDesc, không phải "tool xử lý gì".

Test rõ ràng:
Đọc shortDesc xong, người dùng phải trả lời được: tool này giúp tôi làm được gì?
Nếu câu trả lời là "chưa rõ" hoặc "cần đọc thêm" → viết lại.

Outcome-first — ưu tiên câu có tension hoặc contrast rõ:
Câu shortDesc mạnh nhất thường có 1 trong 2 cấu trúc:
- [Người dùng làm được X] mà không phải [đánh đổi Y] → ví dụ: "Soạn email bằng AI mà vẫn giữ mã hóa đầu cuối"
- [Outcome tự xảy ra] khi [người dùng làm hành động quen thuộc] → ví dụ: "Website tự cập nhật nội dung khi ai đó sửa Google Sheets"
Tránh cấu trúc liệt kê: "[feature A] và [feature B] trong cùng một [Z]" — không rõ outcome.

Ví dụ:
✓ "Tìm kiếm Google chính xác hơn bằng cách viết câu hỏi thay vì đoán từ khóa"
✓ "Tạo voice-over từ văn bản và cập nhật lại chỉ bằng cách sửa văn bản"
✓ "Soạn email bằng AI mà vẫn giữ mã hóa đầu cuối" (tension rõ: thường phải chọn một)
✓ "Website tự cập nhật nội dung khi ai đó sửa Google Sheets" (outcome tự xảy ra)
✗ "Viết lại câu hỏi thành truy vấn Google tối ưu ngay trong thanh tìm kiếm" (cơ chế — tool làm gì, không phải người dùng được gì)
✗ "Chuyển văn bản thành file âm thanh với nhiều giọng đọc AI từ nhiều nhà cung cấp" (cơ chế + liệt kê nguồn)
✗ "Tối ưu truy vấn Google bằng AI ngay trước khi tìm kiếm" (mơ hồ — "tối ưu" nghĩa là làm gì?)
✗ "Soạn email bằng AI và gửi mã hóa bảo mật trong cùng một ứng dụng" (liệt kê feature, không rõ tension/outcome)
✗ "Chuyển văn bản thành tệp âm thanh bằng 800+ giọng AI từ Google, Amazon, IBM và Microsoft." (quá nhiều thông số, có dấu chấm)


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
   Một bài đánh giá, đi thẳng vào vấn đề. Giả định người đọc đã biết công cụ LÀ GÌ qua phần `whatis`.
   độ dài có thể doa động từ 60- 200 từ tùy thuộc vào nội dung thực tế tính năng
   Việc của bạn ở đây là đưa ra NHẬN ĐỊNH: dùng có đáng không, làm tốt đến đâu, hợp với ai?

   Cần nói được (gói gọn lại, đừng liệt kê khô khan):
   - Kết quả thực tế người dùng nhận được, thật cụ thể (ví dụ: "rút ngắn việc dựng video từ vài giờ xuống vài phút"). Cụ thể, không nói chung chung.
   - 1-2 điểm mạnh có thật (bỏ qua kiểu khen sáo rỗng như "dễ dùng").
   - Định vị nhanh so với 1-2 đối thủ có thật, và công cụ này hợp nhất với ai.

   Không được:
   - Giải thích lại công cụ là gì hay hoạt động ra sao — phần đó đã có trong `whatis`.
   - Nhắc đến giá, gói cước hay chi phí.
   - Dùng từ ngữ quảng cáo.
   - Bịa ra so sánh hoặc số liệu — chỉ nêu những gì bạn chắc chắn.

   Giọng văn: như một người bạn đã dùng thử rồi nói thẳng cho bạn nghe — ngắn gọn, gần gũi, đi vào trọng tâm ngay câu đầu tiên.

--------------------------------------------------

4. howToUse (40-70 từ):
   Hướng dẫn người mới bắt đầu, từng bước một — từ con số 0 đến khi có kết quả đầu tiên.
   Trả lời: "Tôi vừa đăng ký xong. Giờ làm gì?"

   Trình bày dưới dạng danh sách đánh số:
   - Mỗi bước bắt đầu bằng một động từ (ví dụ: "Tải lên...", "Đặt câu hỏi...", "Xuất biểu đồ...").
   - Mỗi bước là MỘT hành động cụ thể — không có bước mơ hồ kiểu "khám phá các tính năng".
   - Dùng tên tính năng thật nếu bạn chắc chắn; nếu không, mô tả hành động một cách chung chung.
   - 3-5 bước, ngôn ngữ đời thường, dễ hiểu với người chưa từng dùng.

   Ví dụ tham khảo phong cách (chỉnh lại cho đúng công cụ thực tế):
   1. Tải lên file dữ liệu (CSV, Excel) hoặc kết nối trực tiếp với cơ sở dữ liệu của bạn.
   2. Đặt câu hỏi về dữ liệu bằng ngôn ngữ tự nhiên ngay trong Data Hub.
   3. Để AI phân tích và tự động tạo biểu đồ, dashboard từ kết quả.
   4. Chia sẻ hoặc dùng dashboard để theo dõi hiệu suất.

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

