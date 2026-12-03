create database Bookstore;
use bookstore;
select Genre from books;
select* from books where Genre="Fiction";
select * from books where Published_Year > "1950" ;
select * from customers where country="canada";
select* from orders where Order_Date between "2023-11-1" and "2023-11-30";
select sum(stock) from books;
select title,price from books
order by price desc limit 1;
select* from orders where Total_Amount >20;
select distinct Genre from books;
select title , stock from books
order by stock limit 1;
select sum(Total_amount)as revenue from orders;



