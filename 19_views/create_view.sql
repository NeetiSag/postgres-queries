/* TASK:
   Create a view that summarizes monthly sales by aggregating:
     - OrderMonth (truncated to month)
     - TotalSales, TotalOrders, and TotalQuantities.
*/

-- Create View
CREATE OR REPLACE VIEW sales.V_Monthly_Summary AS
(
SELECT 
		DATE_TRUNC('month',orderdate):: DATE AS OrderMonth,
		SUM(sales) AS TotalSales,
		COUNT(orderid) AS TotalOrders,
		SUM(Quantity) AS TotalQuantities
FROM sales.orders
GROUP BY DATE_TRUNC('month',orderdate):: DATE
)