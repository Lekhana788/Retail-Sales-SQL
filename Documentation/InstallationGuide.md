# Installation and Setup Guide

## Prerequisites
- MySQL 8.x installed and running
- MySQL Workbench or terminal access
- Sufficient privileges to create databases and tables

## Steps
1. Create a schema in MySQL.
2. Run scripts in the Database folder in order.
3. Verify that tables and views exist.
4. Execute sample reports from reports.sql.

## Example Commands
```sql
CREATE DATABASE retail_sales_db;
USE retail_sales_db;
SOURCE Database/create_database.sql;
SOURCE Database/tables.sql;
SOURCE Database/constraints.sql;
SOURCE Database/indexes.sql;
SOURCE Database/functions.sql;
SOURCE Database/procedures.sql;
SOURCE Database/triggers.sql;
SOURCE Database/views.sql;
SOURCE Database/inserts.sql;
```

## Notes
If you use MySQL Workbench, open each script and run it sequentially.
