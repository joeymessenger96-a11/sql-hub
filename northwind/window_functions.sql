-- Number each customer's orders chronologically
SELECT CustomerID, OrderDate,
ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS order_num
FROM Orders;

-- Most expensive product in each category
SELECT * FROM (
  SELECT CategoryID, ProductName, UnitPrice,
  ROW_NUMBER() OVER (PARTITION BY CategoryID ORDER BY UnitPrice DESC) AS rn
  FROM Products
) WHERE rn = 1;
