# SEO Content Pipeline (Gemini + Playwright)

Pipeline tự động hóa: đọc JSON → ghép prompt → gửi vào Gemini Pro qua trình duyệt giả lập → lưu kết quả.

## Cài đặt

```bash
pip install -r requirements.txt
playwright install chromium
```

## Cấu trúc

```
seo-pipeline/
├── config.py              # ⭐ Sửa PROMPT_TEMPLATE ở đây
├── main.py                # Entry point
├── gemini_client.py       # Logic điều khiển Gemini
├── data/
│   └── input.json         # Input data
├── output/
│   └── results.json       # Output (tự tạo)
└── browser_data/          # Session login (tự tạo, KHÔNG commit lên git)
```

## Sử dụng

**Lần đầu** (login Google):
```bash
python main.py
```
→ Cửa sổ Chromium mở → đăng nhập Google → chờ pipeline tự chạy.
Session lưu vào `browser_data/`, lần sau không cần login lại.

**Các lần sau** có thể chạy headless:
```bash
python main.py --headless
```

**Tùy chỉnh input/output:**
```bash
python main.py --input data/products.json --output output/seo.json
```

## Format input JSON

```json
[
  {
    "name": "...",
    "description": "...",
    "shortDescription": "...",
    "websiteUrl": "..."
  }
]
```

## Format output JSON

```json
[
  {
    "index": 1,
    "input": { ... },           // copy của item gốc
    "seo_content": "...",       // text Gemini trả về
    "error": null,              // hoặc message lỗi nếu fail
    "timestamp": "2026-..."
  }
]
```

Output được **lưu sau mỗi item** → crash giữa chừng vẫn còn data.

## Cơ chế auto-detect "response xong"

Kết hợp 2 tín hiệu trong `_wait_for_response()`:
1. Nút **Stop generating** biến mất → Gemini đã ngừng stream
2. Nội dung response **không đổi** trong `STABLE_REQUIRED_SECONDS` giây liên tiếp

Cả 2 phải thỏa mãn mới coi là xong. Tinh chỉnh ở `config.py`.

## Cảnh báo

- Google **có thể detect** và tạm khóa tài khoản nếu chạy quá nhiều/quá nhanh. Pipeline đã có:
  - `user-agent` thật, `viewport` thật, locale vi-VN
  - Patch `navigator.webdriver`
  - Delay giữa các prompt (`DELAY_BETWEEN_PROMPTS`)
  - Gõ phím có delay (giả lập người gõ)
- Vẫn nên: chạy số lượng vừa phải, không spam, không chạy song song nhiều instance.
- Selectors trong `config.py` có thể **lỗi thời khi Google update UI** → cập nhật ở `SELECTORS`.

## Khuyến nghị thay thế

Dùng **Gemini API** (https://aistudio.google.com) sẽ:
- Ổn định hơn, không lo bị block
- Nhanh hơn nhiều
- Free tier rộng rãi cho Gemini 2.5 Pro
- Code ngắn hơn ~70%

Pipeline này chỉ nên dùng khi bạn có lý do cụ thể không thể dùng API.
