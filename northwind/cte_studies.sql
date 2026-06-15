-- Top 10 customers by total revenue
WITH customer_revenue AS (
  SELECT c.CompanyName,
  SUM(od.UnitPrice * od.Quantity) AS total_revenue
  FROM Customers c
  JOIN Orders o ON c.CustomerID = o.CustomerID
  JOIN [Order Details] od ON o.OrderID = od.OrderID
  GROUP BY c.CompanyName
)
SELECT * FROM customer_revenue
ORDER BY total_revenue DESC
LIMIT 10;

-- Three months with the most orders (chained CTEs + window function)
WITH monthly_orders AS (
  SELECT strftime('%Y-%m', OrderDate) AS month, COUNT(*) AS orders
  FROM Orders GROUP BY month
),
ranked_months AS (
  SELECT *, RANK() OVER (ORDER BY orders DESC) AS rnk FROM monthly_orders
)
SELECT * FROM ranked_months WHERE rnk <= 3;