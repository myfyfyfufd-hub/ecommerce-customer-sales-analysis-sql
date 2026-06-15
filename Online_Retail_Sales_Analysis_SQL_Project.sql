-- Customer Lifetime Value (CLV)
SELECT
CustomerID,
ROUND(SUM(Quantity*UnitPrice),2) AS Customer_Lifetime_Value
FROM online_retail_sql_project
WHERE Quantity > 0
GROUP BY CustomerID
ORDER BY Customer_Lifetime_Value DESC
limit 10 ;

-- Repeat Customers
SELECT
CustomerID,
COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM online_retail_sql_project
WHERE Quantity > 0
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 1
limit 10;

-- Customer Segmentation
SELECT
CustomerID,
SUM(Quantity*UnitPrice) AS Revenue,
CASE
WHEN SUM(Quantity*UnitPrice) >= 10000 THEN 'High Value'
WHEN SUM(Quantity*UnitPrice) >= 5000 THEN 'Medium Value'
ELSE 'Low Value'
END AS Customer_Segment
FROM online_retail_sql_project
GROUP BY CustomerID
limit 16;


















































































































































