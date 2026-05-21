import psycopg2
import sys
sys.stdout.reconfigure(encoding='utf-8')

conn = psycopg2.connect('postgresql://postgres:8989@localhost:5432/new_db')
cur = conn.cursor()

# Check Faq table 
cur.execute("""
    SELECT column_name, data_type 
    FROM information_schema.columns 
    WHERE table_name = 'Faq' 
    ORDER BY ordinal_position
""")
print("=== Faq table columns ===")
for r in cur.fetchall():
    print(f"  {r[0]}: {r[1]}")

# Verify DREAM.page and Article Audio translations
cur.execute("""
    SELECT t.name, tt.locale, tt."shortDesc", tt."whatIs", tt."howToUse", tt."coreFeatures", tt."useCases"
    FROM "Tool" t
    JOIN "ToolTranslation" tt ON t.id = tt."toolId"
    WHERE t.name IN ('DREAM.page', 'Article Audio') AND tt.locale = 'en'
""")
print("\n=== Verifying ToolTranslation ===")
cols = [desc[0] for desc in cur.description]
for row in cur.fetchall():
    for c, v in zip(cols, row):
        val_str = str(v)[:150] if v else "NULL"
        print(f"  {c}: {val_str}")
    print("  ---")

# Verify FAQs
cur.execute("""
    SELECT t.name, f.question, f.answer
    FROM "Faq" f
    JOIN "Tool" t ON t.id = f."toolId"
    WHERE t.name IN ('DREAM.page', 'Article Audio') AND f.locale = 'en'
""")
print("\n=== Verifying Faqs ===")
for row in cur.fetchall():
    print(f"  {row[0]} -> Q: {row[1]} | A: {row[2][:100]}")

# Count tools
cur.execute('SELECT COUNT(*) FROM "Tool"')
print(f"\nTotal Tools: {cur.fetchone()[0]}")

cur.execute('SELECT COUNT(*) FROM "ToolTranslation"')
print(f"Total ToolTranslations: {cur.fetchone()[0]}")

cur.execute('SELECT COUNT(*) FROM "ToolTranslation" WHERE locale = \'en\'')
print(f"ToolTranslations (en): {cur.fetchone()[0]}")

conn.close()
