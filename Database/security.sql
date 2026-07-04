-- Security examples for roles, users, and privileges.

USE retail_sales_db;

CREATE ROLE analyst_role;
CREATE ROLE admin_role;

GRANT SELECT ON retail_sales_db.* TO analyst_role;
GRANT ALL PRIVILEGES ON retail_sales_db.* TO admin_role;

CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'StrongPassword123!';
CREATE USER 'analyst'@'localhost' IDENTIFIED BY 'AnalystPass123!';

GRANT analyst_role TO 'analyst'@'localhost';
GRANT admin_role TO 'app_user'@'localhost';

REVOKE analyst_role FROM 'analyst'@'localhost';
