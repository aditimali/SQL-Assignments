create DATABASE CUSTOMERS_ORDERS;
USE CUSTOMERS_ORDERS;
CREATE TABLE CUSTOMERS2(
CUSTOMER_ID INT AUTO_INCREMENT,
FIRST_NAME VARCHAR(50) NOT NULL,
LAST_NAME VARCHAR(50) NOT NULL,
EMAIL VARCHAR(255) UNIQUE,
PHONE_NUMBER VARCHAR(20),
PRIMARY KEY (CUSTOMER_ID));
SHOW TABLES;
INSERT INTO customers2(FIRST_NAME,LAST_NAME,EMAIL,PHONE_NUMBER)
VALUES("ADITI","MALI","ADITIMALI45@GMAIL.COM",2233445566),
("nishu ","MALI","nishu65@GMAIL.COM",1122335676),
("sami","sharma","sami76@GMAIL.COM",3456278912),
("alex","joe","Alex65@GMAIL.COM",1567345689);
select * from customers2;



create table orders1(
order_id int auto_increment primary key,
customer_id int,
order_date date,
total_amount decimal(10,2),
check (total_amount>0),
foreign key (customer_id) references customers1(customer_id));
desc orders;

insert into orders
(customer_id,order_date,total_amount)
values (1,"2025-10-30",1000),(2,"2025-10-20",2000),
(4,"2025-10-10",3000),(1,"2025-09-12",4000);
select * from orders;


select * from customers
inner join orders
on customers.customer_id = orders.customer_id;
