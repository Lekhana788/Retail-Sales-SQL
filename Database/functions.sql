-- Create user-defined functions.

USE retail_sales_db;

DELIMITER $$
CREATE FUNCTION calculate_tax(amount DECIMAL(10,2)) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
  RETURN amount * 0.10;
END$$

CREATE FUNCTION calculate_discount(amount DECIMAL(10,2), pct DECIMAL(5,2)) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
  RETURN amount * (pct / 100);
END$$

CREATE FUNCTION stock_availability(product_id_param INT) RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE current_stock INT;
  SELECT stock_quantity INTO current_stock FROM inventory WHERE product_id = product_id_param;
  RETURN current_stock;
END$$

CREATE FUNCTION customer_age(birth_date_param DATE) RETURNS INT
DETERMINISTIC
BEGIN
  RETURN TIMESTAMPDIFF(YEAR, birth_date_param, CURDATE());
END$$

CREATE FUNCTION order_total(order_id_param INT) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
  DECLARE total_value DECIMAL(10,2);
  SELECT SUM(line_total) INTO total_value FROM order_details WHERE order_id = order_id_param;
  RETURN COALESCE(total_value, 0.00);
END$$
DELIMITER ;
