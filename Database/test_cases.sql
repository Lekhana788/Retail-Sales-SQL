-- Test cases for major features.

USE retail_sales_db;

-- Test 1: Insert customer
INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
VALUES ('Test', 'User', 'test.user@example.com', '5559999', '999 Test St', 'Seattle', 'WA', '98104', 'USA');

-- Test 2: Update order status
UPDATE orders SET status = 'Processing' WHERE order_id = 1;

-- Test 3: Verify payment status update
UPDATE payments SET status = 'Completed' WHERE order_id = 1;

-- Test 4: Trigger audit log check
SELECT * FROM audit_log ORDER BY log_id DESC LIMIT 10;

-- Test 5: View sales summary
SELECT * FROM sales_summary LIMIT 10;

-- Test 6: Stored procedure execution
CALL add_customer('Sample', 'Customer', 'sample.customer@example.com', '5558888', '400 Sample St', 'Austin', 'TX', '73304', 'USA');

-- Test 7: Function verification
SELECT calculate_tax(100.00) AS tax_amount;
SELECT calculate_discount(100.00, 10.00) AS discount_amount;
SELECT stock_availability(1) AS available_stock;
SELECT customer_age('1990-01-15') AS age;
SELECT order_total(1) AS order_total;
