# pyrefly: ignore [missing-import]
import csv
import json

INPUT_FILE = "tool_en_data.json"
OUTPUT_FILE = "tool_en_data.csv"

def main():
    with open(INPUT_FILE, "r", encoding="utf-8") as f:
        tools = json.load(f)

    if not tools:
        print("[ERROR] No data found in JSON file")
        return

    # Get all column names from the first record
    fieldnames = list(tools[0].keys())

    with open(OUTPUT_FILE, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames, quoting=csv.QUOTE_ALL)
        writer.writeheader()

        for tool in tools:
            row = {}
            for key, val in tool.items():
                if isinstance(val, (list, dict)):
                    row[key] = json.dumps(val, ensure_ascii=False)
                elif val is None:
                    row[key] = ""
                else:
                    row[key] = val
            writer.writerow(row)

    print(f"[OK] Converted {len(tools)} tools to CSV")
    print(f"[FILE] Output: {OUTPUT_FILE}")
    print(f"[COLS] {len(fieldnames)} columns: {', '.join(fieldnames)}")

if __name__ == "__main__":
    main()
