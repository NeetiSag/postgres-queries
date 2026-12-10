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


/* TASK 16:
	   Find the average shipping duration in days for each month.
*/
SELECT
	DATE_TRUNC('month',orderdate):: DATE AS order_month,
	ROUND(AVG(shipdate-orderdate),2) AS avg_shipping_Days
FROM sales.orders
WHERE shipdate IS NOT NULL
GROUP BY DATE_TRUNC('month',orderdate)
ORDER BY order_month

--DIsplay results with month name
SELECT
	TO_CHAR(orderdate,'FMMonth') AS month_name,
	ROUND(AVG(shipdate-orderdate),2) AS avg_shipping_Days
FROM sales.orders
WHERE shipdate IS NOT NULL
GROUP BY TO_CHAR(orderdate,'FMMonth')
ORDER BY month_name

/* TASK 17:
   Time Gap Analysis: Find the number of days between each order and the previous order.
*/

SELECT
	orderid,
	orderdate,
	sales,
	LAG(orderdate) OVER (ORDER BY orderdate) AS previous_order_date,
	orderdate-LAG(orderdate) OVER (ORDER BY orderdate) AS NoOfDays
FROM sales.orders


--Compare Each Order to the Previous Order
SELECT
	orderid,
	orderdate,
	sales,
	LAG(sales) OVER (ORDER BY orderdate,orderid) AS previous_order_sales,
	sales-LAG(sales) OVER (ORDER BY orderdate,orderid) AS sales_difference
FROM sales.orders

/* ==============================================================================
   ISDATE()
===============================================================================*/


SELECT isdate('2026-12-10')

SELECT version()

CREATE OR REPLACE FUNCTION isdate(val TEXT)
RETURNS BOOLEAN AS $$
BEGIN
    IF val IS NULL OR TRIM(val) = '' THEN
        RETURN FALSE;
    END IF;
    
    PERFORM val::DATE;
    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

SELECT isdate('2026-12-10')

