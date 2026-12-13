/* ============================================================
   SQL WINDOW AGGREGATION | COUNT
   ============================================================ */

/* TASK 1:
   Find the Total Number of Orders and the Total Number of Orders for Each Customer
*/

SELECT
	orderid,
	orderdate,
	customerid,
	COUNT(*) OVER() TotalOrders,
	COUNT(*) OVER(PARTITION BY customerid) TotalOrdersByCustomers
FROM sales.orders

/* TASK 2:
   - Find the Total Number of Customers
   - Find the Total Number of Scores for Customers
   - Find the Total Number of Countries
*/

SELECT
	customerid,
	score,
	country,
	COUNT(*) OVER() NoOfCustomers,
	COUNT(country) OVER() NoOfCountries,
	COUNT(score) OVER () TotalScores
FROM sales.customers

/* TASK 3:
   Check whether the table 'OrdersArchive' contains any duplicate rows
*/
SELECT
	*
FROM (
	SELECT
		orderid,
		COUNT(*) OVER(PARTITION BY orderid) CheckDuplicates
FROM sales.ordersarchive
)t
WHERE CheckDuplicates>1

/* ============================================================
   SQL WINDOW AGGREGATION | SUM
   ============================================================ */

/* TASK 4:
   - Find the Total Sales Across All Orders 
   - Find the Total Sales for Each Product
*/

SELECT
	orderid,
	productid,
	sales,
	SUM(sales) OVER() TotalSales,
	SUM(sales) OVER(PARTITION BY productid) TotalSalesProduct
FROM sales.orders

/* TASK 5:
   Find the Percentage Contribution of Each Product's Sales to the Total Sales
*/

SELECT
	productid,
	SUM(sales) OVER() TotalSales,
	ROUND((sales:: NUMERIC/ SUM(sales) OVER()) * 100,2)AS PercentageTotal
FROM sales.orders


/* ============================================================
   SQL WINDOW AGGREGATION | AVG
   ============================================================ */

/* TASK 6:
   - Find the Average Sales Across All Orders 
   - Find the Average Sales for Each Product
*/

SELECT 
	orderid,
	sales,
	productid,
	ROUND(AVG(sales::NUMERIC) OVER(),2) AllOrders,
	ROUND(AVG(sales::NUMERIC) OVER(PARTITION BY productid),2) AS AllProducts
FROM sales.orders

/* TASK 7:
   Find the Average Scores of Customers
*/
SELECT
	customerid,
	score,
	ROUND(AVG(COALESCE(score,0)) OVER(),2) AvgScore
FROM sales.customers

/* TASK 8:
   Find all orders where Sales exceed the average Sales across all orders
*/
SELECT
*
FROM(
	SELECT
		orderid,
		sales,
		ROUND(AVG(sales) OVER (),2) AvgSales
	FROM sales.orders
)t
WHERE sales>= AvgSales

/* ============================================================
   SQL WINDOW AGGREGATION | MAX / MIN
   ============================================================ */

/* TASK 9:
   Find the Highest and Lowest Sales across all orders
*/

SELECT
	orderid,
	sales,
	MAX(sales) OVER() MaxSale,
	MIN(sales) OVER() MinSale
FROM sales.orders

/* TASK 11:
   Show the employees who have the highest salaries
*/
SELECT
	*
FROM(
	SELECT
		employeeid,
		firstname,
		salary,
		MAX(salary) OVER() HighestSalary
	FROM sales.employees
)t
WHERE salary=HighestSalary

/* TASK 12:
   Find the deviation of each Sale from the minimum and maximum Sales
*/

SELECT
	orderid,
	productid,
	sales,
	MIN(sales) OVER() LowestSale,
	MAX(sales) OVER() Highestsale,
	sales - MIN(sales) OVER() DeviationFromMin,
	sales - MAX(sales) OVER() DeviationFromMax 
FROM sales.orders

/* ============================================================
   Use Case | ROLLING SUM & AVERAGE
   ============================================================ */

/* TASK 13:
   Calculate the moving average of Sales for each Product over time
*/

SELECT
	orderid,
	productid,
	sales,
	orderdate,
	ROUND(AVG(sales) OVER(PARTITION BY productid),2) AvgByProduct,
	ROUND(AVG(sales) OVER(PARTITION BY productid ORDER BY orderdate),2) MovingAvg	
FROM sales.orders

/* TASK 14:
   Calculate the moving average of Sales for each Product over time,
   including only the next order
*/

SELECT
	orderid,
	productid,
	sales,
	orderdate,
	ROUND(AVG(sales) OVER(PARTITION BY productid ORDER BY orderdate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING),2) ROllingAvg	
FROM sales.orders
	

	
	
