-- Create triggers for auditing and maintaining data integrity.

USE retail_sales_db;

DELIMITER $$
CREATE TABLE audit_log (
  log_id INT AUTO_INCREMENT PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  action_type VARCHAR(20) NOT NULL,
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  details TEXT DEFAULT NULL
) ENGINE=InnoDB;

CREATE TRIGGER trg_inventory_update
AFTER UPDATE ON inventory
FOR EACH ROW
BEGIN
  INSERT INTO audit_log(table_name, action_type, details)
  VALUES ('inventory', 'UPDATE', CONCAT('Inventory updated for product ', NEW.product_id, ' from ', OLD.stock_quantity, ' to ', NEW.stock_quantity));
END$$

CREATE TRIGGER trg_payment_update
AFTER UPDATE ON payments
FOR EACH ROW
BEGIN
  INSERT INTO audit_log(table_name, action_type, details)
  VALUES ('payments', 'UPDATE', CONCAT('Payment status changed to ', NEW.status));
END$$

CREATE TRIGGER trg_order_status_update
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN
  INSERT INTO audit_log(table_name, action_type, details)
  VALUES ('orders', 'UPDATE', CONCAT('Order ', NEW.order_id, ' status changed to ', NEW.status));
END$$

CREATE TRIGGER trg_prevent_delete
BEFORE DELETE ON products
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Deletion of products is not allowed. Use deactivation instead.';
END$$
DELIMITER ;
