-- Schema operations examples: ALTER, DROP, TRUNCATE, RENAME.

USE retail_sales_db;

-- Example ALTER TABLE
ALTER TABLE customers
ADD COLUMN loyalty_points INT NOT NULL DEFAULT 0;

-- Example RENAME TABLE
RENAME TABLE customers TO retail_customers;

-- Example TRUNCATE TABLE
TRUNCATE TABLE audit_log;

-- Example DROP TABLE (use with caution)
-- DROP TABLE retail_customers;

-- Restore original name if needed
-- RENAME TABLE retail_customers TO customers;
