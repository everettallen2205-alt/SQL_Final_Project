/* Final Project */



-- What is the most commonly ordered product?
SELECT p.ProductName, 
	ROUND(AVG(oi.TotalCost), 2) AS Avg_Cost, 
	SUM(oi.TotalCost ) AS Total_Cost, 
	SUM(oi.Quantity) AS Quantity 
FROM OrderItems oi 
	JOIN Products p 
	ON p.ProductID = oi.ProductID 
GROUP BY p.ProductName 
ORDER BY quantity DESC;



-- Which supplier do we get most of our supplies from?
WITH QuantityOfSupplies AS (
	SELECT s.SupplierName, SUM(pi.Quantity) AS Quantity
	FROM Suppliers s 
		JOIN Purchases p 
		ON s.SupplierID = p.SupplierID 
		JOIN PurchaseItems pi 
		ON pi.PurchaseID = p.PurchaseID 
	WHERE s.SupplierName NOTNULL
	GROUP BY s.SupplierName 
	ORDER BY Quantity 
)
SELECT s.SupplierName, 
	Quantity, 
	RANK() OVER(ORDER BY qs.Quantity DESC) AS Rank_Of_Supplies_Purchased
FROM Suppliers s 
	JOIN QuantityOfSupplies qs
	ON s.SupplierName = qs.SupplierName;



-- Which category has the highest profits?
SELECT s.CategoryName AS Category_Name, 
	s.SubcategoryName AS Subcategory_Name, 
	COUNT(*) AS Times_Purchased, 
	SUM(oi.Quantity) AS Total_Purchased, 
	ROUND(AVG(oi.UnitPrice), 2) AS Avg_price,
	ROUND(SUM(oi.TotalCost), 2) AS Total_Sales
FROM Products p 
	JOIN Subcategories s 
	ON p.SubcategoryID = s.SubcategoryID 
	JOIN OrderItems oi 
	ON p.ProductID = oi.ProductID 
GROUP BY s.CategoryName, s.SubcategoryName
ORDER BY Total_Sales DESC;



-- Which company has bought the most from us?
SELECT c.CompanyName, 
	COUNT(*) AS Shipments_Sent, 
	SUM(oi.Quantity) AS Total_Items, 
	SUM(oi.TotalCost) AS Total_Sales
FROM Customers c 
	JOIN Orders o 
	ON c.CustomerID = o.CustomerID 
	JOIN OrderItems oi 
	ON o.OrderID = oi.OrderID 
WHERE c.CompanyName NOTNULL
GROUP BY c.CompanyName
ORDER BY Total_Sales DESC;



-- Which department has spent the most?
SELECT d.DepartmentName, 
	COUNT(*) AS Total_Orders, 
	SUM(pi.Quantity * pi.UnitPrice) AS Total_Spent, 
	ROUND(AVG(pi.Quantity * pi.UnitPrice), 2) AS Avg_Spent
FROM Employees e 
	JOIN Departments d 
	ON e.DepartmentID = d.DepartmentID 
	JOIN Purchases p 
	ON e.EmployeeID = p.EmployeeID 
	JOIN PurchaseItems pi 
	ON p.PurchaseID = pi.PurchaseID 
WHERE d.DepartmentName NOTNULL
GROUP BY d.DepartmentName 
ORDER BY Total_Spent DESC;







