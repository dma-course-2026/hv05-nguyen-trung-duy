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

/* truy vấn sau khi insert bản ghi */
select * from public.stock_receipts;

/* 3. Core - câu 1 */
/* select đúng dòng trước khi sửa */
select * from public.stock_receipts where receipt_id = '102';
/* UPDATE */
update public.stock_receipts
set quantity = '5' where receipt_id = '102';
/* select đúng dòng sau khi sửa */
select * from public.stock_receipts where receipt_id = '102';

/* 3. Core - câu 2 */
/* select đúng dòng trước khi sửa */
select * from public.stock_receipts where receipt_id = '105';
/* DELETE */
delete from public.stock_receipts
where receipt_id = '105';
/* select đúng dòng sau khi delete */
select * from public.stock_receipts;

/* 3. Core - câu 3 */
/* select theo order by và limit */
select * from public.stock_receipts 
where received_on = (select max(received_on) from public.stock_receipts)
order by receipt_id desc limit 2;


/* 4. Core - Q1 */
select public.stock_receipts.receipt_id, public.stock_receipts.received_on, public.stock_receipts.quantity, public.dml_products.product_name, public.product_categories.category_description
from public.stock_receipts
inner join public.dml_products
on public.stock_receipts.product_id = public.dml_products.product_id
inner join public.product_categories
on public.dml_products.category_id = public.product_categories.category_id
order by public.stock_receipts.receipt_id asc;

/* 4. Core - Q2 */
select public.stock_receipts.product_id, public.stock_receipts.receipt_id, public.stock_receipts.received_on, public.dml_products.product_name
from public.stock_receipts
full outer join public.dml_products
on public.stock_receipts.product_id = public.dml_products.product_id
order by public.stock_receipts.product_id asc, public.stock_receipts.receipt_id asc;

/* 5. Stretch - Q2 */
select public.stock_receipts.product_id, public.stock_receipts.receipt_id, public.stock_receipts.received_on, public.dml_products.product_name
from public.stock_receipts
right join public.dml_products
on public.stock_receipts.product_id = public.dml_products.product_id
order by public.stock_receipts.product_id asc, public.stock_receipts.receipt_id asc;

/* 4. Core - Q3 */
select public.dml_products.product_id, public.dml_products.product_name
from public.stock_receipts
full outer join public.dml_products
on public.stock_receipts.product_id = public.dml_products.product_id
where public.stock_receipts.receipt_id is null
and public.dml_products.product_id is not null
order by public.dml_products.product_id asc;
