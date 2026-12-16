/* ============================================================
   SQL WINDOW VALUE | LEAD, LAG
   ============================================================ */

/* TASK 1:
   Analyze the Month-over-Month Performance by Finding the Percentage Change in Sales
   Between the Current and Previous Months
*/
SELECT
	*,
	ROUND(
		((CurrentMonthSales - PreviousMonthSales)::NUMERIC / NULLIF(PreviousMonthSales, 0)) * 100,1) AS MoM_Perc
FROM(
	SELECT
		EXTRACT(MONTH FROM orderdate) AS ordermonth,
		SUM(sales) AS CurrentMonthSales,
		LAG(SUM(sales)) OVER(ORDER BY EXTRACT(MONTH FROM orderdate)) AS PreviousMonthSales
	FROM sales.orders
	GROUP BY ordermonth
)t


/* TASK 2:
   Customer Loyalty Analysis - Rank Customers Based on the Average Days Between Their Orders
*/
SELECT
	customerid,
	ROUND(AVG(DaysUntilNextOrder),2),
	RANK() OVER(ORDER BY ROUND(AVG(DaysUntilNextOrder),2)) RankAvg
FROM(
	SELECT
		orderid,
		customerid,
		orderdate AS CurrentOrder,
		LEAD(orderdate) OVER(PARTITION BY customerid ORDER BY orderdate) AS NextOrder,
		(LEAD(orderdate) OVER(PARTITION BY customerid ORDER BY orderdate)::Date - orderdate::Date) AS DaysUntilNextOrder
	FROM sales.orders
	ORDER BY customerid,orderdate
)t
GROUP BY customerid

/* ============================================================
   SQL WINDOW VALUE | FIRST & LAST VALUE
   ============================================================ */

/* TASK 3:
   Find the Lowest and Highest Sales for Each Product,
   and determine the difference between the current Sales and the lowest Sales for each Product.
*/


SELECT
	productid,
	sales,
	FIRST_VALUE(sales) OVER(PARTITION BY productid ORDER BY sales) lowest_sales,
	LAST_VALUE(sales) OVER(PARTITION BY productid ORDER BY sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) highest_sales,
	sales-FIRST_VALUE(sales) OVER(PARTITION BY productid ORDER BY sales) AS sales_difference
FROM sales.orders