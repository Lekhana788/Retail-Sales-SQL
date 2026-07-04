-- Advanced SQL concepts including joins, aggregates, subqueries, CTEs, and window functions.

USE retail_sales_db;

-- INNER JOIN
SELECT o.order_id, c.first_name, c.last_name, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- LEFT JOIN
SELECT c.customer_id, c.first_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- RIGHT JOIN
SELECT o.order_id, c.first_name
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id;

-- FULL JOIN is not supported in MySQL; use UNION of LEFT and RIGHT joins.
SELECT o.order_id, c.first_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
UNION
SELECT o.order_id, c.first_name
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id;

-- SELF JOIN
SELECT e1.first_name AS employee, e2.first_name AS manager
FROM employees e1
LEFT JOIN employees e2 ON e1.employee_id = e2.employee_id;

-- CROSS JOIN
SELECT c.first_name, p.product_name
FROM customers c
CROSS JOIN products p
LIMIT 20;

-- Aggregate functions
SELECT COUNT(*) AS total_orders, SUM(total_amount) AS revenue, AVG(total_amount) AS average_order_value
FROM orders;

SELECT customer_id, COUNT(order_id) AS total_orders, SUM(total_amount) AS spend
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 50;

-- DISTINCT
SELECT DISTINCT status FROM orders;

-- Single-row subquery
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products);

-- Multiple-row subquery
SELECT customer_id, first_name, last_name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

-- Correlated subquery
SELECT p.product_id, p.product_name
FROM products p
WHERE EXISTS (
  SELECT 1
  FROM order_details od
  WHERE od.product_id = p.product_id
);

-- Nested subquery
SELECT customer_id, first_name
FROM customers
WHERE customer_id IN (
  SELECT customer_id
  FROM orders
  WHERE order_id IN (
    SELECT order_id FROM order_details WHERE quantity > 1
  )
);

-- Scalar subquery
SELECT order_id, (SELECT SUM(line_total) FROM order_details od WHERE od.order_id = o.order_id) AS order_total
FROM orders o;

-- Window functions
SELECT order_id, customer_id, total_amount,
       ROW_NUMBER() OVER (ORDER BY total_amount DESC) AS rn,
       RANK() OVER (ORDER BY total_amount DESC) AS rnk,
       DENSE_RANK() OVER (ORDER BY total_amount DESC) AS drnk,
       NTILE(4) OVER (ORDER BY total_amount DESC) AS bucket,
       LAG(total_amount, 1, 0) OVER (ORDER BY order_id) AS prev_amount,
       LEAD(total_amount, 1, 0) OVER (ORDER BY order_id) AS next_amount,
       FIRST_VALUE(total_amount) OVER (ORDER BY order_id) AS first_amount,
       LAST_VALUE(total_amount) OVER (ORDER BY order_id RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_amount
FROM orders;

-- Simple CTE
WITH recent_orders AS (
  SELECT * FROM orders WHERE order_date >= '2024-01-01'
)
SELECT * FROM recent_orders;

-- Multiple CTEs
WITH high_value_orders AS (
  SELECT order_id, total_amount FROM orders WHERE total_amount > 50
),
order_summary AS (
  SELECT order_id, SUM(line_total) AS total_line_value
  FROM order_details
  GROUP BY order_id
)
SELECT h.order_id, h.total_amount, o.total_line_value
FROM high_value_orders h
JOIN order_summary o ON h.order_id = o.order_id;

-- Recursive CTE
WITH RECURSIVE numbers AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM numbers WHERE n < 5
)
SELECT * FROM numbers;

-- CASE, COALESCE, NULLIF, EXISTS, NOT EXISTS, ANY, ALL
SELECT order_id,
       CASE
         WHEN total_amount > 100 THEN 'High'
         WHEN total_amount > 50 THEN 'Medium'
         ELSE 'Low'
       END AS order_segment,
       COALESCE(NULLIF(status, ''), 'Unknown') AS normalized_status
FROM orders;

SELECT customer_id
FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);

SELECT customer_id
FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);

SELECT product_name
FROM products
WHERE unit_price > ANY (SELECT unit_price FROM products WHERE category_id = 1);

SELECT product_name
FROM products
WHERE unit_price > ALL (SELECT unit_price FROM products WHERE category_id = 2);

SELECT product_id, product_name FROM products WHERE category_id = 1
UNION
SELECT product_id, product_name FROM products WHERE category_id = 2;

SELECT product_id, product_name FROM products WHERE category_id = 1
UNION ALL
SELECT product_id, product_name FROM products WHERE category_id = 2;

SELECT product_id FROM products WHERE category_id = 1
INTERSECT
SELECT product_id FROM products WHERE category_id = 1;

SELECT product_id FROM products WHERE category_id = 1
EXCEPT
SELECT product_id FROM products WHERE category_id = 2;
