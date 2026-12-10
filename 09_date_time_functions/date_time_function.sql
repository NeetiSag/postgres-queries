/* ==============================================================================
   SQL Date & Time Functions
-------------------------------------------------------------------------------
   This script demonstrates various date and time functions in SQL.
   It covers functions such as NOW, DATETRUNC, DATENAME, DATEPART,
   YEAR, MONTH, DAY, EOMONTH, FORMAT, CONVERT, CAST, DATEADD, DATEDIFF,
   and ISDATE.
   
   Table of Contents:
     1. NOW | Date Values
     2. Date Part Extractions (DATETRUNC, DATENAME, DATEPART, YEAR, MONTH, DAY)
     3. DATETRUNC
     4. EOMONTH
     5. Date Parts
     6. FORMAT
     7. CONVERT
     8. CAST
     9. DATEADD / DATEDIFF
    10. ISDATE
===============================================================================
*/

/* ==============================================================================
   NOW() | DATE VALUES
===============================================================================*/

/* TASK 1:
   Display OrderID, CreationTime, a hard-coded date, and the current system date.
*/

SELECT
	orderid,
	creationtime,
	'2026-12-01' AS hardcoded,
	NOW() AS today
FROM sales.orders 

/* ==============================================================================
   DATE PART EXTRACTIONS
   (DATETRUNC, DATENAME, DATEPART, YEAR, MONTH, DAY)
===============================================================================*/

/* TASK 2:
   Extract various parts of CreationTime using DATETRUNC, DATENAME, DATEPART,
   YEAR, MONTH, and DAY.
*/
SELECT
	orderid,
	creationtime,
	-- DATETRUNC Examples
	DATE_TRUNC('year',creationtime) Year_dt,
	DATE_TRUNC('day',creationtime) Day_dt,
	DATE_TRUNC('minute',creationtime) Minute_dt,
	-- DATENAME Examples
	TO_CHAR(creationtime,'FMMonth') AS month_dn,
	TO_CHAR(creationtime,'FMDay') AS weekday_dn,
	-- DATEPART Examples
	DATE_PART('year',creationtime) AS year_dp,
	DATE_PART('month',creationtime) AS month_dp,
	DATE_PART('day',creationtime) AS day_dp,
	DATE_PART('quarter',creationtime) AS quarter_dp,
	DATE_PART('hours',creationtime) AS hour_dp,
	DATE_PART('week',creationtime) AS week_dp,
	EXTRACT(YEAR FROM creationtime) AS year,
	EXTRACT(MONTH FROM creationtime) AS month,
	EXTRACT(DAY FROM creationtime) AS date
FROM sales.orders

/* ==============================================================================
   DATETRUNC() DATA AGGREGATION
===============================================================================*/

/* TASK 3-1:
   Aggregate orders by month using DATETRUNC on CreationTime.
*/
  
SELECT 
	DATE_TRUNC('month',creationtime) Month_dt,
	Count(*) AS order_count
FROM sales.orders
GROUP BY Month_dt

/* TASK 3-2:
   Aggregate orders by year using DATETRUNC on CreationTime.
*/
  
SELECT
	DATE_TRUNC('year',creationtime) Year_dt,
	Count(*) AS order_count
FROM sales.orders
GROUP BY Year_dt

/* ==============================================================================
   EOMONTH()
===============================================================================*/

/* TASK 4:
   Display OrderID, CreationTime, and the end-of-month date for CreationTime.
*/

SELECT 
	orderid,
	creationtime,
	(DATE_TRUNC('month',creationtime) + INTERVAL '1 month -1 day') :: DATE  EndOfMonth,
	DATE_TRUNC('month',creationtime) :: DATE StartOfMonth
FROM sales.orders

/* ==============================================================================
   DATE PARTS | USE CASES
===============================================================================*/

/* TASK 5:
   How many orders were placed each year?
*/

SELECT
	DATE_PART('year',orderdate) as YEAR_dp,
	count(*) AS NoOfOrders
FROM sales.orders
GROUP BY YEAR_dp

/* TASK 6:
   How many orders were placed each month?
*/

SELECT
	DATE_PART('month', orderdate) AS Month_dp,
	COUNT(*) AS NoOfOrders
FROM sales.orders
GROUP BY Month_dp

/* TASK 7:
   How many orders were placed each month (using friendly month names)?
*/

SELECT 
	TO_CHAR(orderdate,'FMMonth') AS MonthName,
	Count(*) AS NoOfOrders
FROM sales.orders
GROUP BY MonthName

/* TASK 8:
   Show all orders that were placed during the month of February.
*/

SELECT 
	*
FROM sales.orders
WHERE DATE_PART('month',orderdate) = 2

/* ==============================================================================
   FORMAT()
===============================================================================*/

/* TASK 9:
   Format CreationTime into various string representations.
*/

SELECT
	orderid,
	creationtime,
	TO_CHAR(creationtime, 'mm/dd/yyyy') AS USA,
	TO_CHAR(creationtime,'dd/mm/yyyy') AS Europe,
	TO_CHAR(creationtime,'dd') AS dd,
	TO_CHAR(creationtime,'Dy') AS dy,
	TO_CHAR(creationtime,'FMDay') AS day,
	TO_CHAR(creationtime,'MM') AS MM,
	TO_CHAR(creationtime,'Mon') AS MON,
	TO_CHAR(creationtime,'FMMonth') AS MONTH
FROM sales.orders

/* TASK 10:
   Display CreationTime using a custom format:
   Example: Day Wed Jan Q1 2025 12:34:56 PM
*/

SELECT
	creationtime,
	TO_CHAR(creationtime,'"Day " Dy Mon "Q" Q YYYY HH12:MM:SS AM') AS CustomFormat
FROM sales.orders

/* TASK 11:
   How many orders were placed each year, formatted by month and year (e.g., "Jan 25")?
*/

SELECT
	TO_CHAR(orderdate,'Mon yy') AS MonthSale,
	COUNT(*) AS TotalSale
FROM sales.orders
GROUP BY MonthSale

/* ==============================================================================
   CONVERT()
===============================================================================*/

/* TASK 12:
   Demonstrate conversion using CONVERT.
*/

SELECT
	'123'::INT AS "String to int CONVERT",
	'2025-08-20' :: DATE AS "String to Date ",
	creationtime,
	creationtime :: DATE AS "Datetime to DATE",
	TO_CHAR(creationtime,'MM-DD-YYYY') AS "USA std. style:32",
	TO_CHAR(creationtime,'DD-MM-YYYY') AS "Europe Std. style:34"
FROM sales.orders

