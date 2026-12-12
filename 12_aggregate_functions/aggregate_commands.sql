-- Find the total number of customers

SELECT
	COUNT(*) AS NoOfCustomers
FROM sales.customers

-- Find the total sales of all orders
SELECT
	SUM(sales) AS TotalSales
FROM sales.orders


-- Find the average sales of all orders

SELECT
	AVG(sales):: INT AS AverageSales
FROM sales.orders

-- Find the highest score among customers
SELECT
	MAX(score) AS MaximumScore
FROM sales.customers

-- Find the lowest score among customers
SELECT
	MIN(score) AS MaximumScore
FROM sales.customers

