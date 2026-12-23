- Cách chuẩn bị dữ lieu:
Bảng product_categories và dml_products tạo theo 01-setup-week-14.md
Thực hiện tạo them stock_receipt bang câu lệnh
CREATE TABLE public.stock_receipts (
    receipt_id INTEGER PRIMARY KEY,
    product_id INTEGER not null references public.dml_products(product_id),
    received_on DATE not null,
    quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0)
);


INSERT INTO public.stock_receipts
    (receipt_id, product_id, received_on, quantity)
VALUES
    (101, 1, '2026-01-05', 6),
    (102, 1, '2026-01-08', 4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08', 8),
    (105, 4, '2026-01-09', 2);
- Q1: 4 dòng
- Q2: 6 dòng
- Q3: 2 dòng
- Xuất hiện áo 2 lần ở Q1 do ở bảng stock_receipt có 2 lần nhập sản phẩm là áo với product_id = 1.