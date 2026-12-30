CREATE SCHEMA IF NOT EXISTS w15_homework;

CREATE TABLE IF NOT EXISTS w15_homework.branches (
    branch_id   VARCHAR(20)  PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS w15_homework.customers (
    customer_id   VARCHAR(20)  PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL
);

CREATE TABLE w15_homework.account_export (
    account_id TEXT NOT null PRIMARY KEY,
    account_type TEXT NOT NULL,
    customer_id VARCHAR(20) NOT null references w15_homework.customers(customer_id),
    branch_id VARCHAR(20) NOT null references w15_homework.branches(branch_id),
);

INSERT INTO w15_homework.branches (branch_id, branch_name)
VALUES
('B01', 'Hà Nội'),
('B02', 'Đà Nẵng'),
('B03', 'Hồ Chí Minh');

INSERT INTO w15_homework.customers (customer_id, customer_name)
VALUES
('C01', 'An'),
('C02', 'Bình'),
('C03', 'Chi');

INSERT INTO w15_homework.account_export (
    account_id, account_type, customer_id, branch_id
) VALUES
    ('A101', 'Thanh toán', 'C01', 'B01'),
    ('A102', 'Tiết kiệm',  'C01', 'B01'),
    ('A103', 'Thanh toán', 'C02', 'B01'),
    ('A104', 'Thanh toán', 'C03', 'B02'),
    ('A105', 'Tiết kiệm',  'C03', 'B02');

SELECT account_id, account_type, customer_id, customer_name, branch_id
FROM w15_homework.account_export
ORDER BY account_id;

ALTER TABLE w15_homework.account_export
DROP COLUMN IF EXISTS customer_name;

/* Q1 */
select distinct w15_homework.customers.customer_id, w15_homework.customers.customer_name, w15_homework.branches.branch_name
from w15_homework.customers
inner join w15_homework.account_export on w15_homework.customers.customer_id = w15_homework.account_export.customer_id
inner join w15_homework.branches on w15_homework.account_export.branch_id = w15_homework.branches.branch_id;

/* Q2 */
select w15_homework.account_export.account_id, w15_homework.account_export.account_type, w15_homework.customers.customer_name
FROM w15_homework.account_export
inner JOIN w15_homework.customers ON w15_homework.account_export.customer_id = w15_homework.customers.customer_id;

/* Q3 */
select w15_homework.account_export.account_id, w15_homework.account_export.account_type, w15_homework.customers.customer_id, w15_homework.customers.customer_name, w15_homework.branches.branch_id, w15_homework.branches.branch_name
FROM w15_homework.account_export
INNER JOIN w15_homework.customers ON w15_homework.account_export.customer_id = w15_homework.customers.customer_id
INNER JOIN w15_homework.branches ON w15_homework.account_export.branch_id = w15_homework.branches.branch_id;

/* Q4 */
INSERT INTO w15_homework.customers (customer_id, customer_name)
VALUES ('C04', 'Dung');

select
    w15_homework.customers.customer_id,
    w15_homework.customers.customer_name,
    w15_homework.account_export.account_id,
    w15_homework.account_export.account_type
from w15_homework.customers
left join w15_homework.account_export
    on w15_homework.customers.customer_id = w15_homework.account_export.customer_id
order by
    w15_homework.customers.customer_id,
    w15_homework.account_export.account_id;