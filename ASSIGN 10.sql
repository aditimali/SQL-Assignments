/*Q10. Window functions - Rank, dense_rank, lead and lag

a) Using customers and orders tables, rank the customers based on their order frequency */

use classicmodels;

SELECT c.customerNumber, c.customerName,
COUNT(o.orderNumber) AS OrderCount,
RANK() OVER (ORDER BY COUNT(o.orderNumber) DESC) AS OrderRank
FROM Customers c
JOIN Orders o ON c.customerNumber = o.customerNumber
GROUP BY c.customerNumber, c.customerName
ORDER BY OrderCount DESC;

-- b) Calculate year wise, month name wise count of orders and year over year (YoY) percentage change. Format the YoY values in no decimals and show in % sign. 

SELECT 
    YEAR(orderDate) AS Year,
    MONTHNAME(orderDate) AS MonthName,
    COUNT(orderNumber) AS OrderCount,
    CONCAT(
        ROUND(
            (COUNT(orderNumber) - LAG(COUNT(orderNumber)) 
             OVER (PARTITION BY MONTH(orderDate) ORDER BY YEAR(orderDate)))
             * 100.0 / LAG(COUNT(orderNumber)) 
             OVER (PARTITION BY MONTH(orderDate) ORDER BY YEAR(orderDate)),
        0
        ), '%'
    ) AS YoY_Change
FROM 
    Orders
GROUP BY 
    YEAR(orderDate), MONTHNAME(orderDate), MONTH(orderDate)
ORDER BY 
    Year, MONTH(orderDate);
    
    
