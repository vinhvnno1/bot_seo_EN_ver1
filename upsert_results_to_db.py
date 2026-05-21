import json
import sys
sys.stdout.reconfigure(encoding='utf-8')
sys.stderr.reconfigure(encoding='utf-8')
import os
import uuid
from datetime import datetime
import psycopg2
import config

DB_URL = config.DATABASE_URL
LOCALE = config.LOCALE


def upsert_from_json(json_path, db_url=None, locale=None):
    """Upsert records from a JSON file into ToolTranslation + Faq tables.
    
    Can be called directly from other modules (e.g. main.py).
    Returns (success_count, warning_count).
    """
    if db_url is None:
        db_url = DB_URL
    if locale is None:
        locale = LOCALE

    if not os.path.exists(json_path):
        print(f"Error: JSON file not found: {json_path}")
        return 0, 0

    print(f"Reading JSON file: {json_path}")
    with open(json_path, "r", encoding="utf-8") as f:
        try:
            records = json.load(f)
        except Exception as e:
            print(f"Error reading JSON: {e}")
            return 0, 0

    if not isinstance(records, list):
        print("Error: JSON structure must be a list.")
        return 0, 0

    print(f"Connecting to database...")
    try:
        clean_url = db_url.split("?")[0] if "?" in db_url else db_url
        conn = psycopg2.connect(clean_url)
        cur = conn.cursor()
    except Exception as e:
        print(f"Database connection error: {e}")
        return 0, 0

    success_count = 0
    warning_count = 0

    try:
        for idx, entry in enumerate(records, 1):
            seo = entry.get("seo_content")
            if not seo:
                print(f"[{idx}] Skipping: no seo_content.")
                continue

            # If seo is a list (multiple drafts generated), pick the first one
            if isinstance(seo, list):
                if len(seo) > 0:
                    seo = seo[0]
                else:
                    print(f"[{idx}] Skipping: empty seo_content list.")
                    continue

            # Tool name from JSON
            tool_name = seo.get("tool_name")
            input_name = entry.get("input", {}).get("name")
            
            # Find tool ID by name
            tool_row = None
            for name_to_try in [tool_name, input_name]:
                if name_to_try:
                    cur.execute('SELECT id, name FROM "Tool" WHERE LOWER(name) = LOWER(%s) LIMIT 1', (name_to_try.strip(),))
                    tool_row = cur.fetchone()
                    if tool_row:
                        break

            if not tool_row:
                print(f"[{idx}] Warning: Tool '{tool_name or input_name}' not found in Tool table. Skipping.")
                warning_count += 1
                continue

            tool_id, matched_name = tool_row
            print(f"[{idx}] Found tool: '{matched_name}' (ID: {tool_id})")

            # Prepare ToolTranslation fields
            short_desc = seo.get("shortDescription") or None
            description = seo.get("description") or None
            what_is = seo.get("whatis") or None
            how_to_use = seo.get("howToUse") or None
            
            core_features = seo.get("coreFeatures")
            if not isinstance(core_features, list):
                core_features = None
                
            use_cases = seo.get("useCases")
            if not isinstance(use_cases, list):
                use_cases = None

            now = datetime.utcnow()

            # Check existing ToolTranslation
            cur.execute('SELECT id FROM "ToolTranslation" WHERE "toolId" = %s AND locale = %s', (tool_id, locale))
            existing_trans = cur.fetchone()

            if existing_trans:
                print(f"  -> Updating ToolTranslation...")
                cur.execute("""
                    UPDATE "ToolTranslation"
                    SET "shortDesc" = %s, description = %s, "whatIs" = %s, "howToUse" = %s,
                        "coreFeatures" = %s, "useCases" = %s, "updatedAt" = %s
                    WHERE "toolId" = %s AND locale = %s
                """, (
                    short_desc, description, what_is, how_to_use,
                    core_features, use_cases, now,
                    tool_id, locale
                ))
            else:
                print(f"  -> Inserting ToolTranslation...")
                trans_id = f"{tool_id}-{locale}"
                cur.execute("""
                    INSERT INTO "ToolTranslation"
                    (id, "toolId", locale, "shortDesc", description, "whatIs", "howToUse",
                     "coreFeatures", "useCases", "isManualOverride", "createdAt", "updatedAt")
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    trans_id, tool_id, locale, short_desc, description, what_is, how_to_use,
                    core_features, use_cases, False, now, now
                ))

            # Handle FAQ
            faq_list = seo.get("faq")
            if isinstance(faq_list, list):
                # Delete old FAQs for this toolId and locale
                cur.execute('DELETE FROM "Faq" WHERE "toolId" = %s AND locale = %s', (tool_id, locale))
                
                faq_added = 0
                for item in faq_list:
                    if isinstance(item, dict):
                        q = item.get("question")
                        a = item.get("answer")
                        if q and a:
                            faq_id = str(uuid.uuid4())
                            cur.execute("""
                                INSERT INTO "Faq" (id, "toolId", locale, question, answer)
                                VALUES (%s, %s, %s, %s, %s)
                            """, (faq_id, tool_id, locale, q, a))
                            faq_added += 1
                if faq_added > 0:
                    print(f"  -> Upserted {faq_added} FAQs.")

            conn.commit()

            # ============ VERIFICATION ============
            verify_ok = True
            print(f"  -> Verifying written data...")

            # Verify ToolTranslation
            cur.execute("""
                SELECT "shortDesc", description, "whatIs", "howToUse", "coreFeatures", "useCases"
                FROM "ToolTranslation"
                WHERE "toolId" = %s AND locale = %s
            """, (tool_id, locale))
            db_row = cur.fetchone()

            if not db_row:
                print(f"  -> [FAIL] ToolTranslation record NOT FOUND after commit!")
                verify_ok = False
            else:
                field_map = {
                    "shortDesc": (db_row[0], short_desc),
                    "description": (db_row[1], description),
                    "whatIs": (db_row[2], what_is),
                    "howToUse": (db_row[3], how_to_use),
                    "coreFeatures": (db_row[4], core_features),
                    "useCases": (db_row[5], use_cases),
                }
                for field_name, (db_val, expected_val) in field_map.items():
                    if expected_val is None:
                        continue
                    if db_val == expected_val:
                        print(f"     [PASS] {field_name}: matched ({str(db_val)[:60]}...)")
                    else:
                        print(f"     [FAIL] {field_name}: MISMATCH!")
                        print(f"            Expected: {str(expected_val)[:80]}...")
                        print(f"            Got:      {str(db_val)[:80]}...")
                        verify_ok = False

            # Verify FAQ count
            if isinstance(faq_list, list):
                cur.execute('SELECT COUNT(*) FROM "Faq" WHERE "toolId" = %s AND locale = %s', (tool_id, locale))
                db_faq_count = cur.fetchone()[0]
                expected_faq_count = sum(1 for item in faq_list if isinstance(item, dict) and item.get("question") and item.get("answer"))
                if db_faq_count == expected_faq_count:
                    print(f"     [PASS] FAQ count: {db_faq_count} records")
                else:
                    print(f"     [FAIL] FAQ count: expected {expected_faq_count}, got {db_faq_count}")
                    verify_ok = False

            if verify_ok:
                print(f"  -> [OK] All data verified for '{matched_name}'.")
                success_count += 1
            else:
                print(f"  -> [WARNING] Verification failed for '{matched_name}'. Data may be incomplete.")
                warning_count += 1

        print(f"\n{'='*60}")
        print(f"  SUMMARY")
        print(f"{'='*60}")
        print(f"  Total processed : {idx}")
        print(f"  Verified OK     : {success_count}")
        print(f"  Warnings/Skipped: {warning_count}")
        print(f"{'='*60}")

    except Exception as e:
        conn.rollback()
        print(f"Error during DB transaction (rolled back): {e}")
        raise e
    finally:
        conn.close()

    return success_count, warning_count


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Upsert JSON results to PostgreSQL new_db")
    parser.add_argument("--json", default="output/results_test.json", help="Path to input JSON file")
    parser.add_argument("--db", default=DB_URL, help="Database URL connection string")
    parser.add_argument("--locale", default=LOCALE, help="Locale to write (default: en)")
    args = parser.parse_args()
    upsert_from_json(args.json, args.db, args.locale)

if __name__ == "__main__":
    main()
