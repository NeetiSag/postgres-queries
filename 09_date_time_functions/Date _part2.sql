/* ==============================================================================
   DATEADD() / DATEDIFF()
===============================================================================*/
/* TASK 14:
   Perform date arithmetic on OrderDate.
*/
SELECT
	orderid,
	orderdate,
	(orderdate + INTERVAL '2 years') :: DATE AS TwoYearsLater,
	(orderdate + INTERVAL '3 months') :: DATE AS ThreeMonthsLater,
	(orderdate - INTERVAL '10 days') :: DATE AS TenDaysBefore
FROM sales.orders

/* TASK 15:
   Calculate the age of employees.
*/

SELECT
	employeeid,
	AGE(CURRENT_DATE,birthdate) AS Exact_Age,
	EXTRACT(YEAR FROM (AGE(CURRENT_DATE,birthdate))) ::INT AS Age 
FROM sales.employees