-- Insert realistic sample data for the project.
-- This script generates large sample datasets for the retail portfolio project.

USE retail_sales_db;

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Electronic devices and accessories'),
('Fashion', 'Clothing and accessories'),
('Home', 'Household and decor items'),
('Books', 'Books and educational material'),
('Sports', 'Sports and fitness items');

INSERT INTO suppliers (supplier_name, contact_person, email, phone, address_line1, city, state, postal_code, country) VALUES
('Global Supply Co', 'Alice Brown', 'alice@globalsupply.com', '5551001', '101 Market St', 'Seattle', 'WA', '98101', 'USA'),
('Northstar Goods', 'Brian Green', 'brian@northstar.com', '5551002', '202 Harbor Rd', 'Austin', 'TX', '73301', 'USA'),
('Prime Traders', 'Cathy White', 'cathy@primetraders.com', '5551003', '303 Lake Ave', 'Chicago', 'IL', '60601', 'USA');

-- Insert 100 customers.
INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country, birth_date)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 100
)
SELECT
  CONCAT('Customer', n),
  CONCAT('User', n),
  CONCAT('customer', n, '@example.com'),
  CONCAT('555', LPAD(n, 4, '0')),
  CONCAT(n, ' Test Street'),
  CASE MOD(n, 5)
    WHEN 0 THEN 'Seattle'
    WHEN 1 THEN 'Austin'
    WHEN 2 THEN 'Chicago'
    WHEN 3 THEN 'Denver'
    ELSE 'Phoenix'
  END,
  CASE MOD(n, 5)
    WHEN 0 THEN 'WA'
    WHEN 1 THEN 'TX'
    WHEN 2 THEN 'IL'
    WHEN 3 THEN 'CO'
    ELSE 'AZ'
  END,
  LPAD(CAST(10000 + n AS CHAR), 5, '0'),
  'USA',
  DATE_SUB(CURDATE(), INTERVAL (20 + MOD(n, 40)) YEAR)
FROM seq;

-- Insert 30 employees.
INSERT INTO employees (first_name, last_name, email, phone, role_title, hire_date, salary, is_active)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 30
)
SELECT
  CONCAT('Emp', n),
  CONCAT('Worker', n),
  CONCAT('emp', n, '@example.com'),
  CONCAT('5552', LPAD(n, 3, '0')),
  CASE MOD(n, 6)
    WHEN 0 THEN 'Sales Associate'
    WHEN 1 THEN 'Warehouse Supervisor'
    WHEN 2 THEN 'Customer Support'
    WHEN 3 THEN 'Inventory Specialist'
    WHEN 4 THEN 'Logistics Coordinator'
    ELSE 'Sales Manager'
  END,
  DATE_SUB(CURDATE(), INTERVAL (365 * (n % 5) + 30) DAY),
  40000 + (n * 1000),
  TRUE
FROM seq;

-- Insert 500 products.
INSERT INTO products (category_id, supplier_id, product_name, sku, unit_price, description, is_active)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 500
)
SELECT
  MOD(n - 1, 5) + 1,
  MOD(n - 1, 3) + 1,
  CONCAT('Product ', n),
  CONCAT('SKU-', LPAD(n, 4, '0')),
  ROUND(10 + (n % 100) * 2.5, 2),
  CONCAT('Sample product description for item ', n),
  TRUE
FROM seq;

-- Insert inventory rows for 500 products.
INSERT INTO inventory (product_id, stock_quantity, reorder_level)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 500
)
SELECT
  n,
  20 + MOD(n, 200),
  5 + MOD(n, 20)
FROM seq;

-- Insert 1000 orders.
INSERT INTO orders (customer_id, employee_id, order_date, status, total_amount)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 1000
)
SELECT
  MOD(n - 1, 100) + 1,
  MOD(n - 1, 30) + 1,
  TIMESTAMP(DATE_ADD('2024-01-01', INTERVAL ((n - 1) % 365) DAY), '10:00:00'),
  CASE MOD(n, 6)
    WHEN 0 THEN 'Pending'
    WHEN 1 THEN 'Processing'
    WHEN 2 THEN 'Packed'
    WHEN 3 THEN 'Shipped'
    WHEN 4 THEN 'Delivered'
    ELSE 'Cancelled'
  END,
  ROUND(25 + (n % 100) * 1.75, 2)
FROM seq;

-- Insert 3000 order details (3 lines per order).
INSERT INTO order_details (order_id, product_id, quantity, unit_price, line_total)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 3000
)
SELECT
  (n - 1) DIV 3 + 1,
  MOD(n - 1, 500) + 1,
  1 + MOD(n, 3),
  ROUND(10 + (MOD(n, 50) * 1.25), 2),
  ROUND((1 + MOD(n, 3)) * (10 + (MOD(n, 50) * 1.25)), 2)
FROM seq;

-- Insert 100 payments for the first 100 orders.
INSERT INTO payments (order_id, payment_method, amount, status, payment_date)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 100
)
SELECT
  n,
  CASE MOD(n, 4)
    WHEN 0 THEN 'Credit Card'
    WHEN 1 THEN 'Debit Card'
    WHEN 2 THEN 'PayPal'
    ELSE 'Bank Transfer'
  END,
  ROUND(25 + (n % 40) * 2.5, 2),
  CASE MOD(n, 4)
    WHEN 0 THEN 'Completed'
    WHEN 1 THEN 'Pending'
    WHEN 2 THEN 'Completed'
    ELSE 'Refunded'
  END,
  TIMESTAMP(DATE_ADD('2024-01-01', INTERVAL ((n - 1) % 90) DAY), '12:00:00')
FROM seq;

-- Insert 100 reviews.
INSERT INTO reviews (customer_id, product_id, rating, review_text, review_date)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 100
)
SELECT
  MOD(n - 1, 100) + 1,
  MOD(n - 1, 500) + 1,
  3 + MOD(n, 3),
  CONCAT('Review text for product ', n),
  TIMESTAMP(DATE_ADD('2024-01-01', INTERVAL ((n - 1) % 90) DAY), '14:00:00')
FROM seq;

-- Insert 50 returns.
INSERT INTO returns (order_id, customer_id, product_id, return_reason, status, return_date)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 50
)
SELECT
  n,
  MOD(n - 1, 100) + 1,
  MOD(n - 1, 500) + 1,
  CONCAT('Reason ', n),
  CASE MOD(n, 3)
    WHEN 0 THEN 'Requested'
    WHEN 1 THEN 'Approved'
    ELSE 'Completed'
  END,
  DATE_ADD('2024-01-01', INTERVAL ((n - 1) % 30) DAY)
FROM seq;
