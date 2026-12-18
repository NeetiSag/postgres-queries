/*-- Step1: Find the total Sales Per Customer (Standalone CTE)
WITH CTE_Total_Sales AS
(
SELECT
	customerid,
	SUM(sales) AS TotalSales
FROM sales.orders
GROUP BY customerid
)

-- Step2: Find the last order date for each customer (Standalone CTE)
, CTE_Last_Order AS
(
SELECT 
	customerid,
	MAX(orderdate) AS LastOrder
FROM sales.orders
GROUP BY customerid
)
-- Step3: Rank Customers based on Total Sales Per Customer (Nested CTE)

, CTE_Rank_Customer AS
(
SELECT
	customerid,
	TotalSales,
	RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
FROM CTE_Total_Sales
)

-- Step4: segment customers based on their total sales (Nested CTE)
, CTE_Customer_Segment As
(
SELECT
	customerid,
	TotalSales, 
	CASE
		WHEN TotalSales > 100 THEN 'High'
		WHEN TotalSales > 50 THEN 'Medium'
		ELSE 'Low'
	END AS CustomerSegments
FROM CTE_Total_Sales
)

--Main Query

SELECT
	c.customerid,
	c.firstname,
	c.lastname,
	cts.TotalSales,
	clo.LastOrder,
	crc.CustomerRank,
	ccs.CustomerSegments
FROM sales.customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON cts.customerid = c.customerid
LEFT JOIN CTE_Last_Order AS clo
ON clo.customerid = c.customerid 
LEFT JOIN CTE_Rank_Customer AS crc
ON crc.customerid = c.customerid
LEFT JOIN CTE_Customer_Segment AS ccs
ON ccs.customerid = c.customerid

*/
/* ==============================================================================
   RECURSIVE CTE | GENERATE SEQUENCE
===============================================================================*/

/* TASK 2:
   Generate a sequence of numbers from 1 to 20.
*/
/*
WITH RECURSIVE Series AS
(
SELECT 1 AS MyNumber
UNION ALL
SELECT MyNumber+1
FROM Series
WHERE MyNumber < 20
)

SELECT * 
FROM Series

/* TASK 3:
   Generate a sequence of numbers from 1 to 1000.
*/
WITH Series AS
(
    -- Anchor Query
    SELECT 1 AS MyNumber
    UNION ALL
    -- Recursive Query
    SELECT MyNumber + 1
    FROM Series
    WHERE MyNumber < 1000
)
-- Main Query
SELECT *
FROM Series
OPTION (MAXRECURSION 5000);
*/
/* ==============================================================================
   RECURSIVE CTE | BUILD HIERARCHY
===============================================================================*/

/* TASK 4:
   Build the employee hierarchy by displaying each employee's level within the organization.
   - Anchor Query: Select employees with no manager.
   - Recursive Query: Select subordinates and increment the level.
*/
WITH RECURSIVE CTE_Emp_Hierarchy AS
(
--Anchor Query
SELECT
	employeeid,
	firstname,
	managerid,
	1 AS Level
FROM sales.employees
WHERE managerid IS NULL
UNION ALL
--Recursive Query
SELECT
	e.employeeid,
	e.firstname,
	e.managerid,
	Level + 1
FROM sales.employees AS e
INNER JOIN CTE_Emp_Hierarchy ceh
ON e.managerid = ceh.employeeid
)

--Main Query
SELECT
	*
FROM CTE_Emp_Hierarchy