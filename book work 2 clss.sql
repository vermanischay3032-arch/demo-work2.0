create database school;
use school;
select * from books;
select Title, Stock
from books;
-- it is yoused for droping the data bases
drop database nischaydb;
create table electronics(

product_id varchar(255) primary key,
product_name varchar(255),
product_qnt int,
product_company varchar(255),
unit_price decimal(10,2),
stock int);

insert into electronics(product_id,product_name,product_qnt,product_company,unit_price,stock)
value("pro1001","laptop",20,"lenovo",47000,46),
("pro1002","ac",30,"decan", 20000,30),
("pro1003","phone",100,"apple",100000,200);
describe electronics;
drop table electronics;

select * from electronics;
select product_id , product_name
from electronics;
 select product_qnt , stock , product_qnt + stock as total 
 from electronics;
 
 select unit_price , product_name from electronics
 where unit_price > 30000;
 
  select unit_price , product_name from electronics
 where unit_price < 30000;
 
  select unit_price , product_name from electronics
 where unit_price <= 30000;
 
  select unit_price , product_name from electronics
 where unit_price != 30000;

 ---- aggregate function 
 
 select sum(product_qnt) from electronics;
 select avg (product_qnt) from electronics;
 select count(product_qnt) from electronics;
 select max(product_qnt) from electronics;
 select min(product_qnt) from electronics;
 
 select * from electronics
 where unit_price >30000 and product_company = "apple";

 select * from electronics
 where product_company in ("apple","lenovo","decan");
 
 select * from electronics
 where product_company not in  ("lenovo","decan");
 
 use school;
 
 -- finding logical 
 
 select*from electronics
 where product_company like "a%" ;
 
  select*from electronics
 where product_company like "%e" ;
 
  select*from electronics
 where product_company like "a%e" ;
 
  select*from electronics
 where product_company like "%p%" ;z
 
 
 
 
 
 
 

