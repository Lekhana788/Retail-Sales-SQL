-- Create useful business views.

USE retail_sales_db;

CREATE VIEW sales_summary AS
SELECT o.order_id, o.order_date, c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       o.total_amount, p.status AS payment_status, s.shipping_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN shipping s ON o.order_id = s.order_id;

CREATE VIEW top_customers AS
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.order_id) AS total_orders, SUM(o.total_amount) AS total_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spend DESC;

CREATE VIEW monthly_revenue AS
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

CREATE VIEW low_stock_products AS
SELECT p.product_id, p.product_name, i.stock_quantity, i.reorder_level
FROM products p
JOIN inventory i ON p.product_id = i.product_id
WHERE i.stock_quantity <= i.reorder_level;

CREATE VIEW employee_performance AS
SELECT e.employee_id, CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
       COUNT(o.order_id) AS orders_handled, SUM(o.total_amount) AS sales_value
FROM employees e
LEFT JOIN orders o ON e.employee_id = o.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name;
