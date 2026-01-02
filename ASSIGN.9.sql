/*Q9. Stored Procedures in SQL with parameters

a. Create a stored procedure Get_country_payments which takes in year and country as inputs and gives year wise, country wise total amount as an output. Format the total amount to nearest thousand unit (K)
Tables: Customers, Payments*/

DELIMITER $$
USE classicmodels$$
CREATE PROCEDURE Get_country_paymentss (IN input_year int,
IN input_country varchar(255)
)
BEGIN
select input_year as year,
input_country as country,
concat(ROUND(sum(p.amount)/1000),'K') as 'Total amount'
from Paymentss p
join customers c on p.customer_id = c.customer_id
where year(p.payment_date) = input_year and c.country = input_country;
END$$


call Get_country_paymentss(2003,'France'); 

