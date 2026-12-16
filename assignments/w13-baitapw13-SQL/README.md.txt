1. Phân loại bảng sản phẩm, JSON sự kiện website, ảnh hóa đơn, ghi âm cuộc gọi thành có cấu trúc, bán cấu trúc hoặc phi cấu trúc. Nêu lý do cho từng trường hợp.
- Bảng sản phẩm: Có cấu trúc - Lưu theo hàng và cột cố định, kiểu dữ liệu rõ ràng.
- JSON sự kiện từ website: Bán cấu trúc - Có thẻ/khóa phân cấp, linh hoạt, không ép một bảng cố định.
- Ảnh hóa đơn: Phi cấu trúc - Dữ liệu hình ảnh thô, chưa có schema hay trường dữ liệu sẵn.
- Ghi âm chăm sóc khách hang: Phi cấu trúc - Dữ liệu âm thanh thô, cần xử lý/chuyển ngữ mới trích xuất thông tin.

2. Muốn tổng hợp tiền từ ảnh hóa đơn, AI/OCR có thể hỗ trợ bước nào? Vì sao cần kiểm tra kết quả trước khi lưu thành bảng và dùng SQL?
- Nhận dạng văn bản
- Trích xuất thông tin từ văn bản đã được nhận dạng
- Chuẩn hóa định dạng dữ lieu
-> Kết quả trích xuất có thể sai, nên cần kiểm tra trước khi dùng để tính toán

3. Phân biệt vai trò của DBeaver, JDBC driver, PostgreSQL và SQL trong môi trường đang dùng. Giải thích thêm dma_course là gì, dma là gì.
- DBeaver: Công cụ quản trị CSDL
- JDBC driver: điều khiển kết nối thông dịch giúp ứng dung viết bằng JAVA hiểu giao thức mạng của PostgreSQL và truyền lệnh SQL/kết quả trả về giữa hai bên
- PostgreSQL: Hệ quản trị cơ sở dữ lieu
- SQL: Là ngôn ngữ dùng để giao tiếp với cơ sở dữ lieu
- dma_course: database
- dma: role để truy cập hệ quản trị cơ sở dữ lieu

4. Nêu bốn thao tác CRUD và lệnh SQL tương ứng. Vì sao chữ C trong CRUD không đồng nghĩa với CREATE TABLE?
- C: Insert
- R: Select
- U: Update
- D: Delete


T1: SQL Error [23505]: ERROR: duplicate key value violates unique constraint "hw13_products_pkey"
  Detail: Key (product_id)=(1) already exists.

T2: SQL Error [23505]: ERROR: duplicate key value violates unique constraint "hw13_products_product_code_key"
  Detail: Key (product_code)=(P001) already exists.

T3: SQL Error [23502]: ERROR: null value in column "product_name" of relation "hw13_products" violates not-null constraint
  Detail: Failing row contains (9, P009, null, Thời trang, 100000.00, 5, null, 2026-12-16, t).

T4: SQL Error [23514]: ERROR: new row for relation "hw13_products" violates check constraint "hw13_products_unit_price_check"
  Detail: Failing row contains (9, P009, Ba lô, Thời trang, -100000.00, 5, null, 2026-12-16, t).