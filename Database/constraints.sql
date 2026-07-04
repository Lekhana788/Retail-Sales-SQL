-- Additional constraints and table modifications.
-- This file demonstrates ALTER TABLE and constraint additions.

USE retail_sales_db;

ALTER TABLE products
  ADD CONSTRAINT chk_product_name_not_blank CHECK (TRIM(product_name) <> '');

ALTER TABLE customers
  ADD CONSTRAINT chk_customer_name_not_blank CHECK (TRIM(first_name) <> '' AND TRIM(last_name) <> '');

ALTER TABLE employees
  ADD CONSTRAINT chk_salary_positive CHECK (salary >= 0);

ALTER TABLE orders
  ADD CONSTRAINT chk_order_status_not_blank CHECK (TRIM(status) <> '');
