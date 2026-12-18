/* ==============================================================================
   SUBQUERY | RESULT TYPES
===============================================================================*/

/* Scalar Query */

SELECT
	ROUND(AVG(sales),2) Average_sales
FROM sales.orders

/* Row Query */
SELECT
	customerid
FROM sales.orders

/* Table Query */

SELECT
	*
FROM sales.orders


/* ==============================================================================
   SUBQUERY | FROM CLAUSE
===============================================================================*/

/* TASK 1:
   Find the products that have a price higher than the average price of all products.
*/

SELECT
	*
FROM(
	SELECT
		productid,
		product,
		price,
		AVG(price) OVER() AS Average_Price
	FROM sales.products
	) t
WHERE price >Average_Price

/* TASK 2:
   Rank Customers based on their total amount of sales.
*/
SELECT
	*,
	RANK() OVER(ORDER BY total_sales DESC) customer_rank
FROM(
	SELECT
		customerid,
		SUM(sales) AS total_sales
	FROM sales.orders
	GROUP BY customerid
)t

/* ==============================================================================
   SUBQUERY | SELECT
===============================================================================*/

/* TASK 3:
   Show the product IDs, product names, prices, and the total number of orders.
*/

SELECT
	productid,
	product,
	price,
	(SELECT COUNT(*) FROM sales.orders )AS total_orders
FROM sales.products


/* ==============================================================================
   SUBQUERY | JOIN CLAUSE
===============================================================================*/

/* TASK 4:
   Show customer details along with their total sales.
*/

SELECT 
	c.*,
	o.Total_sales
FROM sales.customers c
LEFT JOIN(
	SELECT
		customerid,
		SUM(sales) AS Total_sales
	FROM sales.orders
	GROUP BY customerid
	) o
ON c.customerid = o.customerid

/* TASK 5:
   Show all customer details and the total orders of each customer.
*/

SELECT
	c.*,
	o.Total_Orders
FROM sales.customers c
LEFT JOIN(
	SELECT
		customerid,
		COUNT(*) Total_Orders
	FROM sales.orders
	GROUP BY customerid
)o
ON c.customerid = o.customerid

/* ==============================================================================
   SUBQUERY | COMPARISON OPERATORS
===============================================================================*/

/* TASK 6:
   Find the products that have a price higher than the average price of all products.
*/

SELECT
	productid,
	price,
	(SELECT AVG(price) FROM sales.products) AS Avg_price
FROM sales.products
WHERE price >(SELECT AVG(price) FROM sales.products)

/* ==============================================================================
   SUBQUERY | IN OPERATOR
===============================================================================*/

/* TASK 7:
   Show the details of orders made by customers in Germany.
*/
SELECT
	*
FROM sales.orders
WHERE customerid IN 
				(SELECT 
					customerid 
				FROM sales.customers 
				WHERE country ='Germany'
				)

/* TASK 8:
   Show the details of orders made by customers not in Germany.
*/
SELECT
	*
FROM sales.orders
WHERE customerid NOT IN 
					(SELECT 
						customerid 
					FROM sales.customers 
					WHERE country ='Germany'
					)

/* ==============================================================================
   SUBQUERY | ANY OPERATOR
===============================================================================*/

/* TASK 9:
   Find female employees whose salaries are greater than the salaries of any male employees.
*/

SELECT
	employeeid,
	firstname,
	salary
FROM sales.employees 
WHERE gender = 'F'
AND salary > ANY (SELECT salary FROM sales.employees WHERE gender = 'M')

	

