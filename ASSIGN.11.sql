Q11.Subqueries and their applications

a. Find out how many product lines are there for which the buy price value is greater than the average of buy price value. Show the output as product line and its count.*/

SELECT p.productLine,
COUNT(*) AS product_count
FROM Products p
WHERE p.buyPrice > (SELECT AVG(buyPrice) FROM Products)
GROUP BY p.productLine;

