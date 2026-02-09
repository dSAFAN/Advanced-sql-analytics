-- Calculate the total sales per month
-- the running total of sales & moving average price over time
SELECT
order_date,
total_sales,
SUM(total_sales) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total_sales,
SUM(avg_price) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS moving_avg_price
FROM 
	(
	SELECT
	DATETRUNC(MONTH , order_date) AS order_date,
	SUM(sales_amount) AS total_sales,
	AVG(price) AS avg_price
	FROM gold.fact_sales
	WHERE order_date IS NOT NULL
	GROUP BY DATETRUNC(MONTH , order_date))t	

-- Calculate the total sales per year
-- the running total of sales & moving average price over time
SELECT
order_date,
total_sales,
SUM(total_sales) OVER(ORDER BY order_date) AS running_total_sales,
SUM(avg_price) OVER(PARTITION BY order_date ORDER BY order_date) AS moving_avg_price
FROM 
	(
	SELECT
	DATETRUNC(YEAR , order_date) AS order_date,
	SUM(sales_amount) AS total_sales,
	AVG(price) AS avg_price
	FROM gold.fact_sales
	WHERE order_date IS NOT NULL
	GROUP BY DATETRUNC(YEAR , order_date))t