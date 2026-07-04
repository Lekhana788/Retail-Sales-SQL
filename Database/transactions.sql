-- Transaction examples demonstrating ACID properties.

USE retail_sales_db;

START TRANSACTION;

INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
VALUES ('Zoey', 'Adams', 'zoey.adams@example.com', '5554001', '400 D St', 'Seattle', 'WA', '98103', 'USA');

SAVEPOINT before_update;

UPDATE customers
SET city = 'Portland'
WHERE email = 'zoey.adams@example.com';

ROLLBACK TO SAVEPOINT before_update;

COMMIT;

-- Example rollback scenario
START TRANSACTION;
INSERT INTO customers (first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
VALUES ('Mia', 'Carter', 'mia.carter@example.com', '5554002', '500 E St', 'Boston', 'MA', '02102', 'USA');
ROLLBACK;
