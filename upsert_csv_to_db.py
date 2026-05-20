import pandas as pd
from sqlalchemy import create_engine, Table, MetaData
from sqlalchemy.dialects.postgresql import insert

# 1. Cấu hình kết nối (Thay thế bằng thông tin thật của bạn)
DB_USER = "postgres"
DB_PASS = "123456"
DB_HOST = "localhost"
DB_PORT = "5432"
DB_NAME = "my_database"

DATABASE_URL = f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
engine = create_engine(DATABASE_URL)

def upsert_from_csv(csv_path, table_name):
    # 2. Đọc file CSV bằng Pandas
    # Xử lý NaN thành None (tương đương NULL trong SQL) để tránh lỗi khi insert
    df = pd.read_csv(csv_path)
    df = df.where(pd.notnull(df), None) 
    
    # Chuyển DataFrame thành dạng list of dictionaries: [{'id': 1, 'name': 'A'}, ...]
    data_to_upsert = df.to_dict(orient="records")

    if not data_to_upsert:
        print("File CSV trống!")
        return

    # 3. Tải metadata của bảng từ Database
    metadata = MetaData()
    target_table = Table(table_name, metadata, autoload_with=engine)

    # 4. Thực thi lệnh Upsert
    with engine.begin() as conn: 
        # 4.1 Tạo base statement cho việc Insert
        insert_stmt = insert(target_table).values(data_to_upsert)
        
        # 4.2 Cấu hình "ON CONFLICT DO UPDATE"
        upsert_stmt = insert_stmt.on_conflict_do_update(
            index_elements=['id'], # CHÚ Ý: Thay 'id' bằng tên cột Primary Key của bạn
            
            # set_: Chỉ định những cột nào sẽ bị ghi đè (update) nếu trùng 'id'
            set_={
                'name': insert_stmt.excluded.name,
                'status': insert_stmt.excluded.status,
                'updated_at': insert_stmt.excluded.updated_at
            }
        )
        
        # 4.3 Thực thi (Execute)
        result = conn.execute(upsert_stmt)
        print(f"Thành công! Đã xử lý (Insert/Update) {result.rowcount} dòng vào bảng '{table_name}'.")

if __name__ == "__main__":
    CSV_FILE_PATH = "data.csv"   # Đường dẫn tới file csv của bạn
    TABLE_NAME = "my_table"      # Tên bảng trong database
    
    upsert_from_csv(CSV_FILE_PATH, TABLE_NAME)
