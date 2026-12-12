/* ==============================================================================
   HANDLE NULL - DATA AGGREGATION
===============================================================================*/

/* TASK 1: 
   Find the average scores of the customers.
   Uses COALESCE to replace NULL Score with 0.
*/

SELECT
	customerid,
	score,
	COALESCE(score,0),
	AVG(COALESCE(score,0)) OVER() :: INT Avg_score
FROM sales.customers
GROUP BY customerid
ORDER BY customerid

/* ==============================================================================
   HANDLE NULL - MATHEMATICAL OPERATORS
===============================================================================*/

/* TASK 2: 
   Display the full name of customers in a single field by merging their
   first and last names, and add 10 bonus points to each customer's score.
*/

SELECT
	customerid,
	firstname,
	lastname,
	firstname || ' ' || COALESCE (lastname,'  ') AS fullname,
	CONCAT_WS('',firstname, lastname) AS fullname2,
	score,
	(COALESCE(score, 0) + 10) AS AddingBonus
FROM sales.customers

/* TASK 3: 
   Sort the customers from lowest to highest scores,
   with NULL values appearing last.
*/

SELECT
	customerid,
	COALESCE(score,0)
FROM sales.customers
ORDER BY COALESCE(score,0) ASC

/* ==============================================================================
   NULLIF - DIVISION BY ZERO
===============================================================================*/

/* TASK 4: 
   Find the sales price for each order by dividing sales by quantity.
   Uses NULLIF to avoid division by zero.
*/

SELECT
	orderid,
	sales,
	quantity,
	sales / NULLIF(quantity,0) AS sales_price
FROM sales.orders


/* ==============================================================================
   IS NULL - IS NOT NULL
===============================================================================*/

/* TASK 5: 
   Identify the customers who have no scores 
*/

SELECT
	*
FROM sales.customers
WHERE score IS NULL

/* TASK 6: 
   Identify the customers who have scores 
*/

SELECT
	*
FROM sales.customers
WHERE score IS NOT NULL

/* ==============================================================================
   LEFT ANTI JOIN
===============================================================================*/

/* TASK 7: 
   List all details for customers who have not placed any orders 
*/

SELECT
	c.*,
	o.orderid
FROM sales.customers AS c
LEFT JOIN sales.orders AS o
ON c.customerid = o.customerid
WHERE o.customerid IS NULL


SELECT * FROM sales.customers
SELECT* FROM sales.orders

