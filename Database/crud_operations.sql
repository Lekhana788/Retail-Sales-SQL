-- CRUD operations examples.

USE retail_sales_db;

-- INSERT example
INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
VALUES ('Aiden', 'Cooper', 'aiden.cooper@example.com', '5550999', '100 New St', 'Charlotte', 'NC', '28202', 'USA');

-- UPDATE example
UPDATE customers
SET phone = '5551111'
WHERE customer_id = LAST_INSERT_ID();

-- DELETE example
DELETE FROM customers
WHERE customer_id = LAST_INSERT_ID();

-- SELECT example
SELECT customer_id, first_name, last_name, email FROM customers LIMIT 10;

-- Bulk insert example
INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
VALUES
('Mason', 'Scott', 'mason.scott@example.com', '5552001', '200 A St', 'Austin', 'TX', '73302', 'USA'),
('Ella', 'Barnes', 'ella.barnes@example.com', '5552002', '201 B St', 'Austin', 'TX', '73303', 'USA');

-- UPSERT example (MySQL syntax)
INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
VALUES ('Grace', 'Lee', 'grace.lee@example.com', '5553001', '300 C St', 'Seattle', 'WA', '98102', 'USA')
ON DUPLICATE KEY UPDATE phone = VALUES(phone);
