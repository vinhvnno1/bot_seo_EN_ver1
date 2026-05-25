from sqlalchemy import text

# 1. Lấy tất cả Tag
with engine.connect() as conn:
    tags = conn.execute(text('SELECT * FROM "Tag" LIMIT 10')).fetchall()
    for tag in tags:
        print(tag)

# 2. Lấy Tag kèm tên (translation) tiếng Việt
with engine.connect() as conn:
    result = conn.execute(text('''
        SELECT t."id", t."slug", tt."name", tt."locale"
        FROM "Tag" t
        JOIN "TagTranslation" tt ON tt."tagId" = t."id"
        WHERE tt."locale" = 'vi'
        LIMIT 20
    ''')).fetchall()
    for row in result:
        print(row)

# 3. Lấy tất cả Tag của 1 Tool (qua bảng join _ToolToTag)
with engine.connect() as conn:
    result = conn.execute(text('''
        SELECT t."slug", tt."name"
        FROM "Tag" t
        JOIN "_ToolToTag" jtag ON jtag."B" = t."id"
        JOIN "TagTranslation" tt ON tt."tagId" = t."id"
        WHERE jtag."A" = :tool_id
          AND tt."locale" = 'en'
    '''), {"tool_id": "your-tool-id-here"}).fetchall()
    for row in result:
        print(row)
