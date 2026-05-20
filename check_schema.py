import psycopg2
import sys
sys.stdout.reconfigure(encoding='utf-8')

conn = psycopg2.connect('postgresql://postgres:8989@localhost:5432/new_db')
cur = conn.cursor()

# Check Tool table 
cur.execute("""
    SELECT column_name, data_type 
    FROM information_schema.columns 
    WHERE table_name = 'Tool' 
    ORDER BY ordinal_position
""")
print("=== Tool table columns ===")
for r in cur.fetchall():
    print(f"  {r[0]}: {r[1]}")

# Check how Tool and ToolTranslation relate
cur.execute("""
    SELECT t.id, t.name, tt.locale, tt."shortDesc", tt."whatIs"
    FROM "Tool" t
    LEFT JOIN "ToolTranslation" tt ON t.id = tt."toolId"
    WHERE tt.locale = 'en'
    LIMIT 5
""")
print("\n=== Sample Tool + ToolTranslation (en) ===")
cols = [desc[0] for desc in cur.description]
for row in cur.fetchall():
    for c, v in zip(cols, row):
        val_str = str(v)[:120] if v else "NULL"
        print(f"  {c}: {val_str}")
    print("  ---")

# Count tools
cur.execute('SELECT COUNT(*) FROM "Tool"')
print(f"\nTotal Tools: {cur.fetchone()[0]}")

cur.execute('SELECT COUNT(*) FROM "ToolTranslation"')
print(f"Total ToolTranslations: {cur.fetchone()[0]}")

cur.execute('SELECT COUNT(*) FROM "ToolTranslation" WHERE locale = \'en\'')
print(f"ToolTranslations (en): {cur.fetchone()[0]}")

conn.close()
