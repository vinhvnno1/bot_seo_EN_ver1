"""
Pipeline tạo SEO content qua Gemini.

Chạy:
    python main.py                 # chạy với input.json mặc định
    python main.py --headless      # chạy ẩn (chỉ dùng SAU KHI đã login)
    python main.py --input x.json --output y.json

Lần đầu chạy: bắt buộc KHÔNG dùng --headless để login Google.
Session sẽ được lưu ở thư mục browser_data/, lần sau chạy headless cũng được.
"""
import argparse
import asyncio
import csv
import json
import logging
import sys
import re
from datetime import datetime
from pathlib import Path

import config
from gemini_client import GeminiClient

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    datefmt="%H:%M:%S",
)
log = logging.getLogger("pipeline")


def load_input(path: str) -> list[dict]:
    p = Path(path)
    if not p.exists():
        log.error("Không tìm thấy file input: %s", path)
        sys.exit(1)
        
    data = []
    if str(p).endswith(".csv"):
        with p.open(encoding="utf-8", newline='') as f:
            reader = csv.DictReader(f)
            for row in reader:
                data.append({
                    "name": row.get("name", ""),
                    "url": row.get("url", "")
                })
    else:
        with p.open(encoding="utf-8") as f:
            data = json.load(f)
        if not isinstance(data, list):
            log.error("File input phải là JSON array.")
            sys.exit(1)
            
    log.info("Đọc %d items từ %s", len(data), path)
    return data


def build_prompt(item: dict) -> str:
    """Format template với dữ liệu item. Field thiếu -> chuỗi rỗng."""
    return config.PROMPT_TEMPLATE.format(
        name=item.get("name", ""),
        url=item.get("url", ""),
    )


def parse_response_to_json(response_text: str):
    """Trích xuất chuỗi JSON từ response của Gemini và parse."""
    text = response_text.strip()
    # Luôn luôn tìm và trích xuất phần nằm giữa { } hoặc [ ] đầu tiên và cuối cùng
    # Bất kể AI có trả về text thừa (như "JSON\n") hay markdown code block ("```json") hay không
    start_obj = text.find("{")
    start_arr = text.find("[")
    start_idx = min(start_obj, start_arr) if (start_obj != -1 and start_arr != -1) else max(start_obj, start_arr)
    
    end_obj = text.rfind("}")
    end_arr = text.rfind("]")
    end_idx = max(end_obj, end_arr)
    
    if start_idx != -1 and end_idx != -1 and start_idx < end_idx:
        text = text[start_idx:end_idx+1]
            
    try:
        return json.loads(text)
    except Exception as e:
        log.warning("Không thể parse JSON từ response: %s", e)
        return {"raw_text": response_text, "parse_error": str(e)}


def save_output(results: list[dict], path: str):
    """Lưu sau mỗi item -> nếu crash giữa chừng vẫn còn data."""
    p = Path(path)
    p.parent.mkdir(parents=True, exist_ok=True)
    with p.open("w", encoding="utf-8") as f:
        json.dump(results, f, ensure_ascii=False, indent=2)


def load_existing_results(path: str) -> list[dict]:
    p = Path(path)
    if p.exists():
        try:
            with p.open("r", encoding="utf-8") as f:
                return json.load(f)
        except Exception as e:
            log.warning("Không thể đọc file output cũ (%s), bắt đầu lại từ đầu. Lỗi: %s", path, e)
            return []
    return []


async def run(input_path: str, output_path: str, headless: bool):
    items = load_input(input_path)
    results: list[dict] = load_existing_results(output_path)
    processed_count = len(results)
    
    if processed_count > 0:
        log.info("Tìm thấy %d items đã xử lý, tiếp tục từ item %d...", processed_count, processed_count + 1)

    client = GeminiClient(headless=headless)
    try:
        await client.start()
        await client.open_gemini()
        await client.select_model()

        for idx, item in enumerate(items, 1):
            if idx <= processed_count:
                continue
                
            name = item.get("name", f"item_{idx}")
            log.info("[%d/%d] Đang xử lý: %s", idx, len(items), name)

            entry = {
                "index": idx,
                "input": item,
                "seo_content": None,
                "error": None,
                "timestamp": datetime.utcnow().isoformat() + "Z",
            }

            try:
                # Luôn tạo chat mới cho mỗi item để đảm bảo không bị dính nội dung cũ
                await client.new_chat()

                prompt = build_prompt(item)
                max_retries = 2
                attempt = 0
                
                while attempt <= max_retries:
                    if attempt > 0:
                        log.info("  -> Thiếu shortDescription hoặc content_long. Nhấn nút Tạo lại (lần %d/%d)...", attempt, max_retries)
                        try:
                            response = await client.regenerate_response()
                        except Exception as e:
                            log.warning("  -> Lỗi khi Tạo lại: %s. Giữ nguyên kết quả hiện tại.", e)
                            break
                    else:
                        response = await client.send_prompt(prompt)
                        
                    parsed_json = parse_response_to_json(response)
                    entry["seo_content"] = parsed_json
                    
                    has_short_desc = "shortDescription" in parsed_json if isinstance(parsed_json, dict) else False
                    has_content_long = isinstance(parsed_json.get("description"), dict) and "content_long" in parsed_json["description"] if isinstance(parsed_json, dict) else False
                    
                    if has_short_desc and has_content_long:
                        log.info("  -> OK (%d ký tự)", len(response))
                        break
                        
                    attempt += 1
                    
                if attempt > max_retries:
                    log.warning("  -> Đã thử lại %d lần nhưng vẫn thiếu trường, giữ nguyên kết quả.", max_retries)
                    
            except Exception as e:
                log.exception("  -> LỖI: %s", e)
                entry["error"] = str(e)
                if "TargetClosed" in str(type(e).__name__) or "Target page, context or browser has been closed" in str(e):
                    log.error("Trình duyệt đã bị đóng đột ngột. Dừng tiến trình...")
                    results.append(entry)
                    save_output(results, output_path)
                    break

            results.append(entry)
            save_output(results, output_path)  # incremental save

            # Nghỉ giữa các prompt (trừ item cuối)
            if idx < len(items):
                await asyncio.sleep(config.DELAY_BETWEEN_PROMPTS)

        log.info("✓ Hoàn tất. Kết quả: %s", output_path)
    finally:
        await client.stop()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", default=config.INPUT_FILE)
    parser.add_argument("--output", default=config.OUTPUT_FILE)
    parser.add_argument(
        "--headless",
        action="store_true",
        help="Chạy ẩn browser. CHỈ dùng sau khi đã login lần đầu.",
    )
    args = parser.parse_args()
    asyncio.run(run(args.input, args.output, args.headless))


if __name__ == "__main__":
    main()
