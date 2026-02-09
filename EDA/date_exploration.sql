-- 3. Date Exploration

-- Find the Date of first and last order.
-- How many years of Sales are available
SELECT 
MIN(order_date) AS first_order_date ,
MAX(order_date) AS last_order_date,
DATEDIFF(year, MIN(order_date) , MAX(order_date)) AS order_range_years
FROM gold.fact_sales;

-- Find the youngest and oldest customer.
SELECT 
MAX(birthdate) AS youngest_customer_dob,
DATEDIFF(YEAR , MAX(birthdate) , GETDATE()) AS youngest_customer_age,
MIN(birthdate) AS oldest_customer_dob,
DATEDIFF(YEAR , MIN(birthdate) , GETDATE()) AS oldest_customer_age
FROM gold.dim_customers;
