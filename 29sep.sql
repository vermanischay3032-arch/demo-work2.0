CREATE DATABASE subquery_practice;

USE subquery_practice;

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    age INT
);


CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);


CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_amount DECIMAL(10,2),
    order_date DATE
);


CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);




INSERT INTO customers VALUES
(1, 'Aarav', 'Delhi', 25),
(2, 'Priya', 'Mumbai', 30),
(3, 'Rahul', 'Delhi', 28),
(4, 'Neha', 'Pune', 35),
(5, 'Vikram', 'Mumbai', 32),
(6, 'Ananya', 'Delhi', 27),
(7, 'Kabir', 'Jaipur', 29),
(8, 'Isha', 'Pune', 24);



INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 30000),
(103, 'Headphones', 'Electronics', 5000),
(104, 'T-Shirt', 'Clothing', 1500),
(105, 'Jeans', 'Clothing', 2500),
(106, 'Shoes', 'Footwear', 4000),
(107, 'Watch', 'Accessories', 7000),
(108, 'Bag', 'Accessories', 3000);


INSERT INTO orders VALUES
(1001, 1, 101, 1, 55000, '2026-01-10'),
(1002, 2, 102, 1, 30000, '2026-01-12'),
(1003, 3, 103, 2, 10000, '2026-01-15'),
(1004, 4, 104, 3, 4500, '2026-01-18'),
(1005, 5, 105, 2, 5000, '2026-01-20'),
(1006, 1, 106, 1, 4000, '2026-01-22'),
(1007, 3, 107, 1, 7000, '2026-01-25'),
(1008, 6, 108, 2, 6000, '2026-01-28'),
(1009, 2, 101, 1, 55000, '2026-02-02'),
(1010, 5, 102, 2, 60000, '2026-02-05'),
(1011, 4, 103, 1, 5000, '2026-02-08'),
(1012, 7, 104, 4, 6000, '2026-02-10');



INSERT INTO employees VALUES
(201, 'Rohan', 'IT', 90000),
(202, 'Meera', 'HR', 60000),
(203, 'Amit', 'IT', 75000),
(204, 'Sneha', 'Finance', 85000),
(205, 'Karan', 'HR', 70000),
(206, 'Pooja', 'Finance', 95000),
(207, 'Raj', 'IT', 65000),
(208, 'Simran', 'HR', 55000),
(209, 'Arjun', 'Finance', 80000);


-- Q1. Find employees whose salary is greater than the average salary.--

select
employee_name,salary
from employees
where salary>
(
select avg(salary)
from employees);

-- Q2. Find the employee who has the highest salary.-- 

select
employee_name,salary
from employees
where salary>
(
select max(salary)
from employees);

-- Q3. Find the employee who has the lowest salary.

-- Concept: MIN() + subquery


select
employee_name,salary
from employees
where salary>
(
select min(salary)
from employees);


-- Q4. Find products whose price is greater than the average product price.

SELECT product_name,price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- Q5. Find products whose price is equal to the maximum product price.

SELECT product_name,price
FROM products
WHERE price = (
    SELECT max(price)
    FROM products
);

-- Q6. Find customers who live in the same city as Aarav.

SELECT customer_name
FROM customers
WHERE city = (
    SELECT city
    FROM customers
    WHERE customer_name = "Aarav");

-- Q7. Find employees who work in the same department as Rohan.

SELECT employee_name
FROM employees
WHERE department = (
    SELECT department
    FROM employees
    WHERE employee_name = 'Rohan'
);

-- Q8. Find orders whose amount is greater than the average order amount.

SELECT order_id
FROM orders
WHERE order_amount > (
    SELECT AVG(order_amount)
    FROM orders
);

-- Q9. Find customers who have placed at least one order.

SELECT customer_name
FROM customers 
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Q10. Find customers who have never placed an order.

SELECT customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Q11. Find employees whose salary is greater than the average salary of the IT department.

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees 
    WHERE department = "IT"
);


-- Q12. Find employees whose salary is greater than the average salary of their own department.

SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);


-- Q13. Find products that are more expensive than every Clothing product.

select *
from products
where price > all(
select 1
FROM products
    WHERE category = "Clothing"
);


-- Q14. Find products that are more expensive than at least one Clothing product.

select *
from products
where price > any(
select 1
FROM products
    WHERE category = "Clothing"
);

-- Q16. Find customers who have placed at least one order for a Laptop.

select *
from customers
where customer_id in(
select customer_id
from orders
where
product_id =(
select product_id
from products
where product_name ="laptop")); 

-- Q17. Customers who purchased an Electronics product-- 

select *
from customers c
where customer_id in(
select customer_id
from orders o
JOIN products p
        ON o.product_id = p.product_id
    WHERE o.customer_id = c.customer_id
      AND p.category = "Electronics");
      
--  Q18. Products that have never been ordered     
select*
from products p
where not exists (
select 1
from orders o
 WHERE o.product_id = p.product_id);
    
-- Q19. Departments whose average salary is greater than company-wide average

select department,
avg(salary)
from employees
group by department
having avg (salary)>(
select avg (salary)
from employees);

-- Q20. Customers whose total spending is greater than ₹50,000



-- Q21. Find the second-highest salary.

SELECT MAX(salary) AS
 second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees);
    
    -- Q22. Find the third-highest salary.

SELECT MAX(salary) AS
 second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees));
        
--         23. Employee receiving second-highest salary

SELECT employee_name,salary
FROM employees
    order by
    (salary) desc
    limit 1
    offset 1;
    
    SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees
    )
);
    
    -- Q24. Find the highest-paid employee in each department
    
SELECT *
FROM employees e
WHERE salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department= e.department
);

-- Q25. Find employees who earn more than the average salary of their department.
 select *
 from employees e
 where salary > (
SELECT avg(e2.salary)
    FROM employees e2
    WHERE e2.department= e.department
);

-- Q26. Find the department with the highest average salary.

select department  , avg(salary) as average_salary
from employees
group by department 
having avg(salary) = (
select max(dept_avg)
from (
select avg(salary) as dept_avg
from employees
group by department) x
);

-- Q27. Find customers whose total spending is greater than the average spending of all customers

SELECT customer_id, customer_name, SUM(order_amount) AS total_spending
FROM customers
JOIN orders USING (customer_id)
GROUP BY customer_id, customer_name
HAVING SUM(order_amount) > (
    SELECT AVG(total_spending)
    FROM (
        SELECT customer_id, SUM(order_amount) AS total_spending
        FROM orders
        GROUP BY customer_id
    ) AS customer_totals
);

-- Q28. Find the customer with the highest total spending.
 
SELECT customer_id, customer_name, SUM(order_amount) AS total_spending
FROM orders
GROUP BY customer_id ) X
where total_spending<
(select max(total_spending));

-- Q29. Find the second-highest customer spending.
SELECT MAX(total_spending) AS second_highest_spending
FROM (
    SELECT customer_id,
           SUM(order_amount) AS total_spending
    FROM orders o
    GROUP BY customer_id
) x
WHERE total_spending < (
    SELECT MAX(total_spending)
    FROM (
        SELECT customer_id,
               SUM(o.order_amount) AS total_spending
        FROM orders o
        GROUP BY customer_id) y);

-- Q30. Find products whose price is greater than the average price of their own category.

SELECT *
FROM products p
WHERE price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category);


-- Q31. Find customers who purchased every product in the Electronics category.

select *
from customers c
where not exists (
select 1
FROM products p
    WHERE p.category = 'Electronics'
      AND NOT EXISTS (
      select  1 
       FROM orders o
          WHERE o.customer_id = c.customer_id
            AND o.product_id = p.product_id));


-- Q32. Find customers who purchased at least one product from every category.

SELECT *
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM (
        SELECT
        DISTINCT category
        FROM products
    ) categories
    WHERE NOT EXISTS (
        SELECT 1
        FROM orders o
        JOIN products p
            ON o.product_id = p.product_id
        WHERE o.customer_id = c.customer_id
          AND p.category = categories.category));

-- Q33. Find the department where the difference between the highest and lowest salary is greatest.

SELECT department,
       MAX(salary) - MIN(salary) AS salary_difference
FROM employees
GROUP BY department
HAVING MAX(salary) - MIN(salary) = (
    SELECT MAX(salary_difference)
    FROM (
        SELECT department,
               MAX(salary) - MIN(salary) AS salary_difference
        FROM employees
        GROUP BY department) x);
        
--         . Find employees whose salary is greater than the average salary of all other employees in their department.

select *
from employees e
where salary >(
select avg(salary)
from employees e2
where e2.department =e.department);

-- Q35. Find the customer whose order amount is the highest single order amount.
select*
from customers c
where customer_id in (
select customer_id
from orders
where
order_amount = (
select
max(order_amount)
from
orders)
) ;



-- Create a CTE containing all customers and display the result.
WITH customer_cte AS (
    SELECT *
    FROM customers
)
SELECT *
FROM customer_cte;
 
-- Create a CTE containing all products and display only products from the Electronics category.
WITH product_cte AS (
    SELECT *
    FROM products
)
SELECT *
FROM product_cte
WHERE category = 'Electronics';


-- Create a CTE containing all employees and display employees whose salary is greater than 70000.

with employees_cte as(
select*
from employees
)
select*
from employees_cte
where salary > 70000;

-- Using a CTE, find all customers from Delhi.
with customers_cte as(
select*
from customers
)
select*
from customers_cte
where city = "delhi";

-- Using a CTE, find all products with a price greater than 5000.
WITH product_cte AS (
    SELECT *
    FROM products
)
SELECT *
FROM product_cte
WHERE price > 5000;


-- Using a CTE, find all employees working in the IT department.

WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT *
FROM employee_cte
WHERE department = 'IT';

-- Using a CTE, find all customers whose age is greater than 28.

WITH customer_cte AS (
    SELECT *
    FROM customers
)
SELECT *
FROM customer_cte
WHERE age > 28;

-- Using a CTE, find all orders where order_amount is greater than 30000.
WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT *
FROM order_cte
WHERE order_amount > 30000;

-- Q9
-- Using a CTE, find the average product price.--

WITH product_cte AS (
    SELECT *
    FROM products
)
SELECT AVG(price) AS average_price
FROM product_cte; 

-- Using a CTE, find the maximum product price.

WITH product_cte AS (
    SELECT *
    FROM products
)
SELECT MAX(price) AS maximum_price
FROM product_cte;

-- Using a CTE, find the minimum employee salary.
WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT MIN(salary) AS minimum_salary
FROM employee_cte;

-- Using a CTE, find the total order amount.

WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT SUM(order_amount) AS total_order_amount
FROM order_cte;

-- Using a CTE, count the total number of customers.

WITH customer_cte AS (
    SELECT *
    FROM customers
)
SELECT COUNT(*) AS total_customers
FROM customer_cte;

-- Using a CTE, find the average employee salary.

WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT AVG(salary) AS average_salary
FROM employee_cte;

-- Using a CTE, find the maximum order amount.
WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT MAX(order_amount) AS maximum_order_amount
FROM order_cte;

-- Q16
-- Using a CTE, find the average salary of each department

WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT department,
       AVG(salary) AS average_salary
FROM employee_cte
GROUP BY department;

-- Q17
-- Using a CTE, find the total salary paid in each department.

WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT department,
       SUM(salary) AS total_salary
FROM employee_cte
GROUP BY department;

-- Q18
-- Using a CTE, count employees in each department.

WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT department,
       COUNT(*) AS employee_count
FROM employee_cte
GROUP BY department;
-- Q19
-- Using a CTE, find the average product price for each category.
WITH product_cte AS (
    SELECT *
    FROM products
)
SELECT category,
       AVG(price) AS average_price
FROM product_cte
GROUP BY category;
-- Q20
-- Using a CTE, find the number of products in each category.

WITH product_cte AS (
    SELECT *
    FROM products
)
SELECT category,
       COUNT(*) AS product_count
FROM product_cte
GROUP BY category;
-- Q21
-- Using a CTE, find the total sales amount for each customer.
WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT customer_id,
       SUM(order_amount) AS total_sales
FROM order_cte
GROUP BY customer_id;
-- Q22
-- Using a CTE, find the total sales amount for each product.

WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT product_id,
       SUM(order_amount) AS total_sales
FROM order_cte
GROUP BY product_id;
-- Q23
-- Using a CTE, find the number of orders placed by each customer.

WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT customer_id,
       COUNT(*) AS number_of_orders
FROM order_cte
GROUP BY customer_id;

-- Q24
-- Using a CTE, find the total quantity sold for each product.
WITH order_cte AS (
    SELECT *
    FROM orders
)
SELECT product_id,
       SUM(quantity) AS total_quantity_sold
FROM order_cte
GROUP BY product_id;

-- Q25
-- Find departments having an average salary greater than 70000.
WITH employee_cte AS (
    SELECT *
    FROM employees
)
SELECT department,
       AVG(salary) AS average_salary
FROM employee_cte
GROUP BY department
HAVING AVG(salary) > 70000;
-- Q26
-- Find categories having an average product price greater than 5000.

-- Q27
-- Find customers whose total spending is greater than 50000.
-- Q28
-- Find customers who have placed more than one order.
-- Q29
-- Find products whose total quantity sold is greater than 2.
-- Q30
-- Find departments having more than 2 employees.


