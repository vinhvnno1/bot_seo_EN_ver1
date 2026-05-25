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
sys.stdout.reconfigure(encoding='utf-8')
sys.stderr.reconfigure(encoding='utf-8')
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
                    "url": row.get("url", ""),
                    "short_desc": row.get("shortDesc", ""),
                    "what_is": row.get("whatIs", ""),
                    "description_en": row.get("  description", row.get("description", "")),
                    "how_to_use": row.get("howToUse", ""),
                    "core_features": row.get("coreFeatures", ""),
                    "use_cases": row.get("useCases", ""),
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
        short_desc=item.get("short_desc", ""),
        what_is=item.get("what_is", ""),
        description_en=item.get("description_en", ""),
        how_to_use=item.get("how_to_use", ""),
        core_features=item.get("core_features", ""),
        use_cases=item.get("use_cases", ""),
    )


def escape_unescaped_quotes(s: str) -> str:
    """Escape double quotes that are not already escaped."""
    chars = []
    for i, char in enumerate(s):
        if char == '"':
            # count consecutive backslashes preceding it
            bs_count = 0
            j = i - 1
            while j >= 0 and s[j] == '\\':
                bs_count += 1
                j -= 1
            if bs_count % 2 == 0:
                chars.append('\\"')
            else:
                chars.append('"')
        else:
            chars.append(char)
    return "".join(chars)


def repair_json_string(text: str) -> str:
    """
    Sửa lỗi các dấu nháy kép không được escape nằm bên trong các chuỗi JSON.
    Hỗ trợ cả dạng key-value và dạng list item.
    """
    lines = text.splitlines()
    repaired_lines = []
    
    for line in lines:
        stripped = line.strip()
        if not stripped:
            repaired_lines.append(line)
            continue
            
        # Kiểm tra nếu là dòng key-value với value là chuỗi
        colon_idx = line.find(':')
        if colon_idx != -1:
            quote_after_colon = line.find('"', colon_idx + 1)
            if quote_after_colon != -1:
                r_stripped = line.rstrip()
                has_comma = r_stripped.endswith(',')
                if has_comma:
                    r_stripped = r_stripped[:-1].rstrip()
                
                if r_stripped.endswith('"'):
                    last_quote_idx = len(r_stripped) - 1
                    if quote_after_colon < last_quote_idx:
                        prefix = line[:quote_after_colon + 1]
                        content = line[quote_after_colon + 1 : last_quote_idx]
                        suffix = line[last_quote_idx:]
                        
                        escaped_content = escape_unescaped_quotes(content)
                        repaired_lines.append(prefix + escaped_content + suffix)
                        continue
        
        # Kiểm tra nếu là dòng phần tử của danh sách (list item)
        if stripped.startswith('"'):
            r_stripped = line.rstrip()
            has_comma = r_stripped.endswith(',')
            if has_comma:
                r_stripped = r_stripped[:-1].rstrip()
            
            if r_stripped.endswith('"'):
                first_quote_idx = line.find('"')
                last_quote_idx = len(r_stripped) - 1
                if first_quote_idx < last_quote_idx:
                    prefix = line[:first_quote_idx + 1]
                    content = line[first_quote_idx + 1 : last_quote_idx]
                    suffix = line[last_quote_idx:]
                    
                    escaped_content = escape_unescaped_quotes(content)
                    repaired_lines.append(prefix + escaped_content + suffix)
                    continue
                    
        repaired_lines.append(line)
        
    return "\n".join(repaired_lines)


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
        return json.loads(text, strict=False)
    except Exception as e1:
        log.info("Thử sửa lỗi unescaped quotes trong JSON...")
        try:
            repaired = repair_json_string(text)
            return json.loads(repaired, strict=False)
        except Exception as e2:
            log.warning("Không thể parse JSON từ response sau khi repair: %s", e2)
            return {"raw_text": response_text, "parse_error": str(e1)}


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


async def run(input_path: str, output_path: str, headless: bool, start_idx: int = None, end_idx: int = None, force: bool = False):
    items = load_input(input_path)[:100]  # Chỉ chạy 2 ví dụ đầu tiên
    results: list[dict] = load_existing_results(output_path)

    # Backup existing results
    p = Path(output_path)
    if p.exists():
        backup_path = p.with_name(f"{p.name.replace(p.suffix, '')}_backup_{datetime.now().strftime('%Y%m%d_%H%M%S')}{p.suffix}")
        try:
            import shutil
            shutil.copy2(p, backup_path)
            log.info("Đã tạo bản sao lưu tại %s", backup_path)
        except Exception as e:
            log.warning("Không thể tạo bản sao lưu: %s", e)

    # Determine processing range
    if start_idx is None:
        if force:
            start_idx = 1
        else:
            start_idx = len(results) + 1

    if end_idx is None:
        end_idx = len(items)

    log.info("Xử lý items từ index %d đến %d (Force reprocess: %s)", start_idx, end_idx, force)

    if start_idx > len(items) or start_idx < 1:
        log.warning("Start index %d không hợp lệ hoặc vượt quá số lượng items.", start_idx)
        return

    client = GeminiClient(headless=headless)
    try:
        await client.start()
        await client.open_gemini()
        await client.select_model()

        for idx, item in enumerate(items, 1):
            if idx < start_idx or idx > end_idx:
                continue

            # Skip if already exists and force=False
            existing_idx = None
            for i, r in enumerate(results):
                if r.get("index") == idx:
                    existing_idx = i
                    break

            if existing_idx is not None and not force:
                log.info("[%d/%d] Đã có kết quả và force=False, bỏ qua: %s", idx, len(items), item.get("name"))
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
                        log.info("  -> Thiếu trường dữ liệu bắt buộc. Nhấn nút Tạo lại (lần %d/%d)...", attempt, max_retries)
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
                    has_whatis = "whatis" in parsed_json if isinstance(parsed_json, dict) else False
                    has_description = "description" in parsed_json if isinstance(parsed_json, dict) else False
                    has_how_to_use = "howToUse" in parsed_json if isinstance(parsed_json, dict) else False
                    has_core_features = "coreFeatures" in parsed_json if isinstance(parsed_json, dict) else False

                    if has_short_desc and has_whatis and has_description and has_how_to_use and has_core_features:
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
                    if existing_idx is not None:
                        results[existing_idx] = entry
                    else:
                        results.append(entry)
                    results.sort(key=lambda x: x.get("index", 0))
                    save_output(results, output_path)
                    break

            if existing_idx is not None:
                results[existing_idx] = entry
            else:
                results.append(entry)
            
            results.sort(key=lambda x: x.get("index", 0))
            save_output(results, output_path)  # incremental save

            # Nghỉ giữa các prompt (trừ item cuối của range)
            if idx < end_idx and idx < len(items):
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
    parser.add_argument("--start", type=int, default=None, help="Start index (1-based)")
    parser.add_argument("--end", type=int, default=None, help="End index (1-based)")
    parser.add_argument("--force", action="store_true", help="Force reprocessing of items in range")
    args = parser.parse_args()
    asyncio.run(run(args.input, args.output, args.headless, args.start, args.end, args.force))

    # Auto-upsert results to database
    out_path = Path(args.output)
    if out_path.exists():
        log.info("Lưu kết quả vào database...")
        try:
            from upsert_results_to_db import upsert_from_json
            success, warnings = upsert_from_json(args.output, db_url=config.DATABASE_URL, locale=config.LOCALE)
            log.info("Đã hoàn tất lưu database. Thành công: %d, Cảnh báo: %d", success, warnings)
            if success > 0:
                print(f"\n[THÔNG BÁO] Đã lưu và xác minh thành công {success} công cụ vào Database (Locale: {config.LOCALE})!\n")
        except Exception as e:
            log.error("Lỗi khi lưu vào database: %s", e)

    if out_path.exists():
        try:
            ans = input(f"\n[Confirm] Delete output file '{out_path.name}'? (y/N): ").strip().lower()
            if ans in ('y', 'yes'):
                out_path.unlink(missing_ok=True)
                print(f"Deleted '{args.output}'.")
            else:
                print(f"Kept '{args.output}'.")
        except (EOFError, OSError):
            # Bỏ qua khi chạy trong môi trường non-interactive (chạy ngầm)
            pass


if __name__ == "__main__":
    main()