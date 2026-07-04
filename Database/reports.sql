-- Business report queries for the portfolio project.

USE retail_sales_db;

-- Top selling products
SELECT p.product_name, SUM(od.quantity) AS total_units_sold
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_units_sold DESC;

-- Monthly revenue
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

-- Daily sales
SELECT DATE(order_date) AS sale_day, SUM(total_amount) AS daily_sales
FROM orders
GROUP BY DATE(order_date)
ORDER BY sale_day;

-- Inactive customers
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Best employees
SELECT e.employee_id, CONCAT(e.first_name, ' ', e.last_name) AS employee_name, COUNT(o.order_id) AS orders_handled, SUM(o.total_amount) AS sales_value
FROM employees e
LEFT JOIN orders o ON e.employee_id = o.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
ORDER BY sales_value DESC;

-- Most returned products
SELECT p.product_name, COUNT(r.return_id) AS returns_count
FROM returns r
JOIN products p ON r.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY returns_count DESC;

-- Highest spending customers
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name, SUM(o.total_amount) AS total_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spend DESC;

-- Fastest shipping
SELECT s.shipping_id, o.order_id, s.carrier, DATEDIFF(s.shipped_date, o.order_date) AS shipping_days
FROM shipping s
JOIN orders o ON s.order_id = o.order_id
ORDER BY shipping_days ASC;

-- Pending payments
SELECT o.order_id, c.first_name, c.last_name, p.amount, p.status
FROM payments p
JOIN orders o ON p.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE p.status = 'Pending';

-- Inventory status
SELECT p.product_name, i.stock_quantity, i.reorder_level,
       CASE WHEN i.stock_quantity <= i.reorder_level THEN 'Low Stock' ELSE 'In Stock' END AS stock_status
FROM inventory i
JOIN products p ON i.product_id = p.product_id;
