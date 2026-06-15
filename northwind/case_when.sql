-- Categorize products into price tiers
SELECT ProductName, UnitPrice,
CASE
  WHEN UnitPrice < 10 THEN 'Budget'
  WHEN UnitPrice BETWEEN 10 AND 50 THEN 'Mid-range'
  ELSE 'Premium'
END AS price_tier
FROM Products;

-- Conditional aggregation: total freight per year, split by month
-- (turns rows into columns - a pivot-style summary)
SELECT
  strftime('%Y', OrderDate) AS year,
  SUM(CASE WHEN strftime('%m', OrderDate) = '01' THEN Freight ELSE 0 END) AS Jan,
  SUM(CASE WHEN strftime('%m', OrderDate) = '02' THEN Freight ELSE 0 END) AS Feb
FROM Orders
GROUP BY year;
