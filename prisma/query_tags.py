# pyrefly: ignore [missing-import]
from sqlalchemy import create_engine, text

# === CẤU HÌNH KẾT NỐI DATABASE ===
# Thay đổi connection string cho phù hợp với DB của bạn
DATABASE_URL = "postgresql://postgres:postgres@localhost:5432/your_database_name"

engine = create_engine(DATABASE_URL)

with engine.connect() as conn:
    # 1. Lấy tất cả Tag
    print("=== TẤT CẢ TAG ===")
    tags = conn.execute(text('SELECT "id", "slug", "viewCount" FROM "Tag" LIMIT 20')).fetchall()
    for tag in tags:
        print(f"  slug: {tag.slug}, viewCount: {tag.viewCount}")

    print(f"\n  Tổng: {len(tags)} tags\n")

    # 2. Lấy Tag kèm tên translation
    print("=== TAG + TRANSLATION (English) ===")
    result = conn.execute(text('''
        SELECT t."slug", tt."name", tt."locale"
        FROM "Tag" t
        JOIN "TagTranslation" tt ON tt."tagId" = t."id"
        WHERE tt."locale" = 'en'
        LIMIT 20
    ''')).fetchall()
    for row in result:
        print(f"  slug: {row.slug}, name: {row.name}")

    print(f"\n  Tổng: {len(result)} tags\n")

    # 3. Đếm tổng số Tag trong DB
    count = conn.execute(text('SELECT COUNT(*) as total FROM "Tag"')).fetchone()
    print(f"=== TỔNG SỐ TAG TRONG DB: {count.total} ===")
