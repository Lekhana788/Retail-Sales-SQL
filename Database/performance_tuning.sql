-- Performance tuning examples and query optimization notes.

USE retail_sales_db;

-- Review execution plan (MySQL)
EXPLAIN SELECT * FROM orders WHERE status = 'Delivered';

-- Example of a query benefiting from indexes
SELECT * FROM orders WHERE customer_id = 10;

-- Example of a covering index concept
-- CREATE INDEX idx_orders_customer_status ON orders(customer_id, status);
