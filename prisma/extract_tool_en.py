# pyrefly: ignore [missing-import]
import csv
import json
import sys

INPUT_FILE = "tool_en_data.sql"
OUTPUT_FILE = "tool_en_data.json"

# Tên các cột theo thứ tự trong COPY statement
COLUMNS = [
    "id", "name", "slug", "url", "locale", "timestamp",
    "shortDesc", "description", "whatIs", "howToUse",
    "icon", "logoUrl", "screenshotUrl", "videoUrl", "images",
    "affiliateUrl", "couponCode", "pricingType", "website",
    "toolifyUrl", "twitterUrl", "discordUrl", "productHuntUrl",
    "socialLinks", "isFeatured", "isJustLaunched", "isVerified",
    "isAd", "rejectionReason", "monthlyTraffic", "monthlyVisits",
    "collectionCount", "impressions", "clicksOrganic", "clicksPaid",
    "domainAuthority", "viewCount", "clickCount", "averageRating",
    "reviewCount", "reviewScore", "ratingCount", "upvoteCount",
    "trafficRank", "last6MonthGrowth", "last3MonthGrowth",
    "last1MonthGrowth", "nuxtTraffic", "companyInfo",
    "coreFeatures", "useCases", "attributes",
    "step1", "step2", "ownerId",
    "createdAt", "created_at_db", "updatedAt",
    "adPriority", "isFreeTool", "status"
]

def parse_pg_array(val: str) -> list:
    """Parse PostgreSQL array format {val1,val2,...} thành Python list."""
    if not val or val == "\\N" or val == "{}":
        return []
    # Bỏ dấu { }
    val = val.strip("{}")
    if not val:
        return []
    # Parse CSV-style (xử lý dấu phẩy trong ngoặc kép)
    reader = csv.reader([val], quotechar='"', delimiter=',')
    return list(next(reader))

def parse_value(val: str):
    """Convert giá trị PostgreSQL sang Python."""
    if val == "\\N":
        return None
    if val in ("t", "f"):
        return val == "t"
    # Thử parse JSON
    if val.startswith("{") and ":" in val:
        try:
            return json.loads(val)
        except (json.JSONDecodeError, ValueError):
            pass
    # Thử parse number
    try:
        if "." in val:
            return float(val)
        return int(val)
    except (ValueError, TypeError):
        pass
    return val

def main():
    tools = []
    in_data = False

    with open(INPUT_FILE, "r", encoding="utf-8") as f:
        for line in f:
            # Tìm dòng bắt đầu dữ liệu (sau COPY ... FROM stdin;)
            if line.startswith("COPY public."):
                in_data = True
                continue

            # Kết thúc dữ liệu
            if in_data and line.strip() == "\\.":
                in_data = False
                continue

            if not in_data:
                continue

            # Parse mỗi dòng dữ liệu (tab-separated)
            fields = line.rstrip("\n").split("\t")

            if len(fields) != len(COLUMNS):
                print(f"[WARN] Skipping row with {len(fields)} cols (need {len(COLUMNS)})")
                continue

            row = {}
            for col, val in zip(COLUMNS, fields):
                if col in ("coreFeatures", "useCases"):
                    row[col] = parse_pg_array(val)
                else:
                    row[col] = parse_value(val)

            tools.append(row)

    # Ghi ra JSON
    with open(OUTPUT_FILE, "w", encoding="utf-8") as f:
        json.dump(tools, f, ensure_ascii=False, indent=2, default=str)

    print(f"[OK] Extracted {len(tools)} tools from Tool_en")
    print(f"[FILE] Output: {OUTPUT_FILE}")

    # Stats
    with_desc = sum(1 for t in tools if t.get("description"))
    with_features = sum(1 for t in tools if t.get("coreFeatures"))
    with_whatIs = sum(1 for t in tools if t.get("whatIs"))
    print(f"\n[STATS]")
    print(f"   Has description:  {with_desc}/{len(tools)}")
    print(f"   Has coreFeatures: {with_features}/{len(tools)}")
    print(f"   Has whatIs:       {with_whatIs}/{len(tools)}")

if __name__ == "__main__":
    main()
