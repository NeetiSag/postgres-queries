/* ==============================================================================
   SQL WINDOW FUNCTIONS | OVER CLAUSE
===============================================================================*/

/* TASK 1: 
   Find the total sales across all orders,
   additionally providing details such as OrderID and OrderDate 
*/


SELECT
	orderid,
	orderdate,
	productid,
	sales,
	SUM(sales) OVER() Totalsales
FROM sales.orders

/* ==============================================================================
   SQL WINDOW FUNCTIONS | PARTITION CLAUSE
===============================================================================*/

/* TASK 2: 
   Find the total sales across all orders and for each product,
   additionally providing details such as OrderID and OrderDate 
*/

SELECT
	orderid,
	orderdate,
	productid,
	sales,
	SUM(sales) OVER() Totalsales,
	SUM(sales) OVER(partition by productid) SalesByProduct
FROM sales.orders

/* TASK 3: 
   Find the total sales across all orders, for each product,
   and for each combination of product and order status,
   additionally providing details such as OrderID and OrderDate 
*/

SELECT
	orderid,
	orderdate,
	productid,
	sales,
	SUM(sales) OVER() TotalSales,
	SUM(sales) OVER(PARTITION BY productid) SalesByProducts,
	SUM(sales) OVER(PARTITION BY productid ,orderstatus) SalesByProductsStatus
FROM sales.orders

/* ==============================================================================
   SQL WINDOW FUNCTIONS | ORDER CLAUSE
===============================================================================*/

/* TASK 4: 
   Rank each order by Sales from highest to lowest */

SELECT
	orderid,
	orderdate,
	sales,
	RANK() OVER(ORDER BY sales DESC) RankSales
FROM sales.orders

