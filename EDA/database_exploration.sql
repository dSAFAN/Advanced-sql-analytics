-- 1.Database Exploration

-- Explore all Objects in Database.

SELECT * FROM INFORMATION_SCHEMA.TABLES;

-- Explore all Columns in Database.

SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers';
