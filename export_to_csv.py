import json
import csv
import os

INPUT_FILE = r"c:\Users\Admin\PycharmProjects\bot_seo_EN_ver1\output\results.json"
OUTPUT_FILE = r"c:\Users\Admin\PycharmProjects\bot_seo_EN_ver1\output\results.csv"

def main():
    if not os.path.exists(INPUT_FILE):
        print(f"Error: {INPUT_FILE} does not exist.")
        return

    with open(INPUT_FILE, "r", encoding="utf-8") as f:
        data = json.load(f)

    if not data:
        print("Error: JSON file is empty.")
        return

    # Prepare rows
    rows = []
    for item in data:
        # Extract input data
        input_data = item.get("input", {})
        original_name = input_data.get("name", "")
        original_short_desc = input_data.get("shortDescription", "")
        original_desc = input_data.get("description", "")
        website_url = input_data.get("url", input_data.get("websiteUrl", ""))

        # Extract SEO content
        seo_content = item.get("seo_content", {})
        if seo_content is None:
            seo_content = {}
            
        seo_tool_name = seo_content.get("tool_name", "")
        seo_short_desc = seo_content.get("shortDescription", "")
        
        seo_desc_obj = seo_content.get("description", {})
        if isinstance(seo_desc_obj, dict):
            seo_content_long = seo_desc_obj.get("content_long", "")
            seo_sections = json.dumps(seo_desc_obj.get("sections", []), ensure_ascii=False)
        else:
            seo_content_long = ""
            seo_sections = "[]"

        # Errors
        error = item.get("error", "")
        seo_error = seo_content.get("error", "")
        parse_error = seo_content.get("parse_error", "")
        raw_text = seo_content.get("raw_text", "")
        
        row = {
            "index": item.get("index", ""),
            "original_name": original_name,
            "original_shortDescription": original_short_desc,
            "original_description": original_desc,
            "websiteUrl": website_url,
            "seo_tool_name": seo_tool_name,
            "seo_shortDescription": seo_short_desc,
            "seo_content_long": seo_content_long,
            "seo_sections": seo_sections,
            "error": error,
            "seo_error": seo_error,
            "parse_error": parse_error,
            "raw_text": raw_text,
            "timestamp": item.get("timestamp", "")
        }
        rows.append(row)

    # Write to CSV
    fieldnames = [
        "index", "original_name", "original_shortDescription", "original_description", "websiteUrl",
        "seo_tool_name", "seo_shortDescription", "seo_content_long", "seo_sections",
        "error", "seo_error", "parse_error", "raw_text", "timestamp"
    ]

    with open(OUTPUT_FILE, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)

    print(f"Successfully converted {len(rows)} items to {OUTPUT_FILE}")

if __name__ == "__main__":
    main()
