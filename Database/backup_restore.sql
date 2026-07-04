-- Backup and restore guidance for MySQL.

-- Example backup command:
-- mysqldump -u root -p retail_sales_db > retail_sales_backup.sql

-- Example restore command:
-- mysql -u root -p retail_sales_db < retail_sales_backup.sql

-- Example logical backup of a single table:
-- mysqldump -u root -p retail_sales_db orders > orders_backup.sql
