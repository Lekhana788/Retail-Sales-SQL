-- Create stored procedures for common business operations.

USE retail_sales_db;

DELIMITER $$
CREATE PROCEDURE add_customer(
  IN p_first_name VARCHAR(50),
  IN p_last_name VARCHAR(50),
  IN p_email VARCHAR(100),
  IN p_phone VARCHAR(20),
  IN p_address_line1 VARCHAR(100),
  IN p_city VARCHAR(50),
  IN p_state VARCHAR(50),
  IN p_postal_code VARCHAR(20),
  IN p_country VARCHAR(50)
)
BEGIN
  INSERT INTO customers(first_name, last_name, email, phone, address_line1, city, state, postal_code, country)
  VALUES (p_first_name, p_last_name, p_email, p_phone, p_address_line1, p_city, p_state, p_postal_code, p_country);
END$$

CREATE PROCEDURE place_order(
  IN p_customer_id INT,
  IN p_employee_id INT,
  IN p_product_id INT,
  IN p_quantity INT
)
BEGIN
  DECLARE v_unit_price DECIMAL(10,2);
  DECLARE v_line_total DECIMAL(10,2);
  DECLARE v_order_id INT;

  SELECT unit_price INTO v_unit_price FROM products WHERE product_id = p_product_id;
  SET v_line_total = v_unit_price * p_quantity;

  INSERT INTO orders(customer_id, employee_id, status, total_amount)
  VALUES (p_customer_id, p_employee_id, 'Pending', v_line_total);

  SET v_order_id = LAST_INSERT_ID();

  INSERT INTO order_details(order_id, product_id, quantity, unit_price, line_total)
  VALUES (v_order_id, p_product_id, p_quantity, v_unit_price, v_line_total);
END$$

CREATE PROCEDURE update_inventory(
  IN p_product_id INT,
  IN p_adjustment INT
)
BEGIN
  UPDATE inventory
  SET stock_quantity = stock_quantity + p_adjustment,
      last_updated = CURRENT_TIMESTAMP
  WHERE product_id = p_product_id;
END$$

CREATE PROCEDURE generate_sales_report(
  IN p_start_date DATE,
  IN p_end_date DATE
)
BEGIN
  SELECT DATE(order_date) AS sale_day, SUM(total_amount) AS daily_revenue
  FROM orders
  WHERE order_date BETWEEN p_start_date AND p_end_date
  GROUP BY DATE(order_date)
  ORDER BY sale_day;
END$$

CREATE PROCEDURE cancel_order(IN p_order_id INT)
BEGIN
  UPDATE orders
  SET status = 'Cancelled'
  WHERE order_id = p_order_id;
END$$
DELIMITER ;
