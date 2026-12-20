
-- Query the View
SELECT 
	OrderMonth,
	TotalSales,
	TotalOrders,
	TotalQuantities,
	SUM(TotalSales) OVER(ORDER BY OrderMonth) AS RunningTotal
FROM V_Monthly_Summary