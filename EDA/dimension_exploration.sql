-- 2. Dimesion Exploration

-- Explore All Countries our customers come from.
SELECT DISTINCT country FROM gold.dim_customers;

-- Explore All Categories "The Major Divisions"
SELECT DISTINCT category , subcategory , product_name FROM gold.dim_products
ORDER BY 1,2,3;

SELECT DISTINCT category ,COUNT(DISTINCT subcategory ) FROM gold.dim_products
GROUP BY category;


