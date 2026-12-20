/* ==============================================================================
   VIEW USE CASE | HIDE COMPLEXITY
===============================================================================*/

/* TASK:
   Create a view that combines details from Orders, Products, Customers, and Employees.
   This view abstracts the complexity of multiple table joins.
*/
CREATE VIEW sales.V_Order_Details AS(
	SELECT
		o.orderid,
		CONCAT(COALESCE(c.firstname,''),' ',COALESCE(c.lastname,'')) AS CustomerName,
		c.country AS CustomerCountry,
		o.orderdate,
		p.product,
		p.category,
		CONCAT(COALESCE(e.firstname,''),' ',COALESCE(e.lastname,'')) AS SalesName,
		e.department,
		o.sales,
		o.quantity
	FROM sales.orders o
	LEFT JOIN sales.products p
	ON p.productid = o.productid
	LEFT JOIN sales.customers c
	ON c.customerid = o.customerid
	LEFT JOIN sales.employees e
	ON e.employeeid = o.salespersonid
)
