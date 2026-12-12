/* ==============================================================================
   USE CASE: CATEGORIZE DATA
===============================================================================*/

/* TASK 1: 
   Create a report showing total sales for each category:
	   - High: Sales over 50
	   - Medium: Sales between 20 and 50
	   - Low: Sales 20 or less
   The results are sorted from highest to lowest total sales.
*/

SELECT
Category,
SUM(sales) AS TotalSales
FROM(
	SELECT
		orderid,
		sales,
	CASE 
		WHEN sales > 50 THEN 'High'
		WHEN sales >20 THEN 'Medium'
		ELSE 'Low'
	END Category
	FROM sales.orders
)t
GROUP BY  Category
ORDER BY TotalSales DESC

/* ==============================================================================
   USE CASE: MAPPING
===============================================================================*/

/* TASK 2: 
   Retrieve customer details with abbreviated country codes 
*/

SELECT
	customerid,
	firstname,
	lastname,
	country,
	CASE 
		WHEN country = 'Germany' THEN 'DE'
		WHEN country = 'USA' THEN 'US'
		ELSE 'NA'
	END country_abbr
FROM sales.customers


