/* ============================================================
   SQL WINDOW RANKING | ROW_NUMBER, RANK, DENSE_RANK
   ============================================================ */

/* TASK 1:
   Rank Orders Based on Sales from Highest to Lowest
*/

SELECT
	orderid,
	sales,
	ROW_NUMBER() OVER(ORDER BY sales DESC) AS SalesRank_Row,
	RANK()OVER(ORDER BY sales DESC) AS SalesRanK_Rank,
	DENSE_RANK() OVER(ORDER BY sales DESC) AS SalesRank_Dense
FROM sales.orders


/* TASK 2:
   Use Case | Top-N Analysis: Find the Highest Sale for Each Product
*/
SELECT
	*
FROM (
SELECT 
	orderid,
	productid,
	sales,
	ROW_NUMBER() OVER(PARTITION BY productid ORDER BY sales DESC) RankByProduct
FROM sales.orders
)t
WHERE RankByProduct = 1

/* TASK 3:
   Use Case | Bottom-N Analysis: Find the Lowest 2 Customers Based on Their Total Sales
*/
SELECT
	*
FROM
(
SELECT
	customerid,
	SUM(sales) AS TotalSales,
	ROW_NUMBER() OVER(ORDER BY SUM(sales) ASC) RankCustomers
FROM sales.orders
GROUP BY customerid
)t 
WHERE RankCustomers <= 2

/* TASK 4:
   Use Case | Assign Unique IDs to the Rows of the 'Order Archive'
*/

SELECT
	ROW_NUMBER() OVER(ORDER BY orderid, orderdate) AS UniqueID,
	*
FROM sales.ordersarchive

/* TASK 5:
   Use Case | Identify Duplicates:
   Identify Duplicate Rows in 'Order Archive' and return a clean result without any duplicates
*/
SELECT
	*
FROM(
SELECT
	ROW_NUMBER() OVER(PARTITION BY orderid ORDER BY creationtime DESC) AS rn,
	*
FROM sales.ordersarchive
)t
WHERE rn=1

/* ============================================================
   SQL WINDOW RANKING | NTILE
   ============================================================ */

/* TASK 6:
   Divide Orders into Groups Based on Sales
*/

SELECT
	orderid,
	sales,
	productid,
	NTILE(1) OVER(ORDER BY sales) AS OneBucket,
	NTILE(2) OVER(ORDER BY sales) AS TwoBucket,
	NTILE(3) OVER(ORDER BY sales) AS ThreeBucket,
	NTILE(4) OVER(ORDER BY sales) AS FourBucket,
	NTILE(2) OVER(PARTITION BY productid ORDER BY sales ) AS TwoBucketByProducts
FROM sales.orders

/* TASK 7:
   Segment all Orders into 3 Categories: High, Medium, and Low Sales.
*/
SELECT
	orderid,
	sales,
	Buckets,	
	CASE 
		WHEN Buckets = 1 THEN 'HIGH'
		WHEN Buckets = 2 THEN 'Medium'
		WHEN Buckets = 3 THEN 'LOW'
	END AS SalesSegmentation
FROM(
	SELECT
		orderid,
		sales,
		NTILE(3) OVER(ORDER BY sales DESC) AS Buckets
	FROM sales.orders
)t

/* TASK 8:
   Divide Orders into Groups for Processing
*/

SELECT
	orderid,
	sales,
	NTILE(5) OVER(ORDER BY orderid) AS GroupOrders
FROM sales.orders

/* ============================================================
   SQL WINDOW RANKING | CUME_DIST
   ============================================================ */

/* TASK 9:
   Find Products that Fall Within the Highest 40% of the Prices
*/
SELECT
	product,
	price,
	DistRank,
	CONCAT(DistRank*100,'%') AS DistRankPerc
FROM(
	SELECT
		product,
		price,
		CUME_DIST() OVER(ORDER BY price DESC) AS DistRank
	FROM sales.products
)t
WHERE DistRank <=0.4
		