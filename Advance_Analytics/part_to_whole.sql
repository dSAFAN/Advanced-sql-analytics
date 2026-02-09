-- Which categories contribute the most overall sales?
WITH sales_per_category AS (
SELECT 
p.category,
SUM(s.sales_amount) total_sales
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON s.product_key = p.product_key
GROUP BY p.category)

SELECT 
category,
total_sales,
SUM(total_sales) OVER() overall_sales,
CONCAT(ROUND((CAST (total_sales AS FLOAT) / SUM(total_sales) OVER()) * 100, 2 ) , '%') AS percentage_total
FROM sales_per_category
ORDER BY total_sales DESC