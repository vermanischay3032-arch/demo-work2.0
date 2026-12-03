CREATE DATABASE window_functions_practice;

USE window_functions_practice;

CREATE TABLE employees (
    employee_id INT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    joining_date DATE
);

INSERT INTO employees
(employee_id, name, department, salary, joining_date)
VALUES
(101, 'Aarav Sharma', 'IT', 90000, '2021-01-15'),
(102, 'Priya Singh', 'IT', 75000, '2022-03-10'),
(103, 'Rahul Verma', 'IT', 75000, '2023-06-20'),
(104, 'Sneha Gupta', 'IT', 60000, '2024-01-12'),
(105, 'Vikram Patel', 'IT', 50000, '2024-08-05'),

(106, 'Ananya Mehta', 'HR', 70000, '2021-02-18'),
(107, 'Rohan Kumar', 'HR', 65000, '2022-05-11'),
(108, 'Neha Joshi', 'HR', 65000, '2023-04-25'),
(109, 'Karan Malhotra', 'HR', 55000, '2024-02-15'),
(110, 'Isha Kapoor', 'HR', 45000, '2024-09-01'),

(111, 'Aditya Rao', 'Finance', 95000, '2020-07-10'),
(112, 'Pooja Nair', 'Finance', 85000, '2021-11-20'),
(113, 'Manish Shah', 'Finance', 85000, '2022-08-14'),
(114, 'Kavya Iyer', 'Finance', 65000, '2023-05-18'),
(115, 'Arjun Das', 'Finance', 55000, '2024-03-22'),

(116, 'Sahil Khan', 'Sales', 80000, '2021-04-12'),
(117, 'Meera Joshi', 'Sales', 70000, '2022-06-16'),
(118, 'Nikhil Jain', 'Sales', 70000, '2023-01-25'),
(119, 'Simran Kaur', 'Sales', 60000, '2023-09-19'),
(120, 'Dev Patel', 'Sales', 50000, '2024-05-10');





CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO orders
(order_id, customer_id, order_date, amount)
VALUES
(1001, 201, '2026-01-05', 2500),
(1002, 201, '2026-01-12', 1800),
(1003, 201, '2026-01-20', 3200),
(1004, 201, '2026-02-03', 1500),

(1005, 202, '2026-01-07', 4000),
(1006, 202, '2026-01-15', 2200),
(1007, 202, '2026-01-25', 3500),
(1008, 202, '2026-02-10', 2800),

(1009, 203, '2026-01-03', 1200),
(1010, 203, '2026-01-18', 2600),
(1011, 203, '2026-01-28', 1900),
(1012, 203, '2026-02-05', 3100),

(1013, 204, '2026-01-10', 5000),
(1014, 204, '2026-01-22', 3500),
(1015, 204, '2026-02-01', 4200),
(1016, 204, '2026-02-12', 2800);



-- roww no

select
  name,
  department,
  salary,
  row_number()over (partition by department order by salary desc)
  as row_num
  from employees;
  
  select
  name,
  department,
  salary,
  row_number()over 
 ( order by salary desc)
  as row_num
  from employees;
  
  
  
--   rank--

select
  name,
  department,
  salary,
  rank()over 
 ( order by salary desc)
  as salary_rank
  from employees;
  
--   partation --
select
  name,
  department,
  salary,
  rank()over(
  partition by department
 order by salary desc)
  as salary_rank
  from employees;  
  
  
--   dense rank--
  
  select
  name,
  department,
  salary,
  dense_rank()over 
 ( order by salary desc)
  as salary_rank
  from employees;

--   partation --
select
  name,
  department,
  salary,
 dense_rank ()over(
  partition by department
 order by salary desc)
  as salary_rank
  from employees;  
  
--   ntel

select
  name,
  department,
  salary,
  ntile(4)over 
 ( order by salary desc)
  as ssalary_qurtaile
  from employees;
  
--   led  lead

-- Easy Window Function Questions — Using Only Your Data
-- Employees Table
  
-- ROW_NUMBER()
-- Give a unique row number to every employee based on salary from highest to lowest.

select
  name,
  salary,
  row_number()over
  (order by salary desc)
  as row_num
  from employees;
  
-- ROW_NUMBER() + PARTITION BY
-- Give a unique row number to employees within each department, ordered by salary descending.

select
  name,
  department,
  salary,
  row_number()over (partition by department order by salary desc)
  as row_num
  from employees;

-- RANK()
-- Rank all employees based on salary from highest to lowest.

select
  name,
  salary,
  rank()over 
 ( order by salary desc)
  as salary_rank
  from employees;


-- RANK() + PARTITION BY
-- Rank employees within each department based on salary from highest to lowest.
select
  name,
  department,
  salary,
  rank()over(
  partition by department
 order by salary desc)
  as salary_rank
  from employees;
  
-- DENSE_RANK()
-- Give a dense rank to all employees based on salary from highest to lowest.
select
  name,
  salary,
  dense_rank()over 
 ( order by salary desc)
  as salary_rank
  from employees;

-- DENSE_RANK() + PARTITION BY
-- Give a dense rank to employees within each department based on salary.

select
  name,
  department,
  salary,
 dense_rank ()over(
  partition by department
 order by salary desc)
  as salary_rank
  from employees;  
  
  
-- AVG() OVER()
-- Display each employee's salary along with the average salary of all employees.

select
  name,
  salary,
 avg(salary) over()
  as avg_salary
  from employees;

-- AVG() OVER(PARTITION BY)
-- Display each employee's salary along with the average salary of their department.

select
  name,
  department,
  salary,
 avg(salary) 
 over(
PARTITION BY department)
  as avg_salary
  from employees;
  
-- SUM() OVER()
-- Display each employee's salary along with the total salary of all employees.
select
  name,
  salary,
 sum(salary) over()
  as total_salary
  from employees;

-- SUM() OVER(PARTITION BY)
-- Display each employee's salary along with the total salary of their department.
select
  name,
  department,
  salary,
 avg(salary) 
 over(
PARTITION BY department)
  as total_salary
  from employees;
  
-- Orders Table
-- ROW_NUMBER()
-- Give a row number to all orders based on order_date from oldest to newest.

select
  order_id,
  order_date,
 row_number ()
 over(
 order by order_date asc)
  as row_numb
  from orders; 
  
-- ROW_NUMBER() + PARTITION BY
-- Give a row number to orders for each customer based on order_date.

select
  order_id,
  customer_id,
  order_date,
 row_number()
 over(
 partition by customer_id asc)
  as row_numb
  from orders;

-- RANK()
-- Rank all orders based on amount from highest to lowest.

SELECT 
    *,
    RANK() OVER (ORDER BY amount DESC) AS amount_rank
FROM orders;

-- RANK() + PARTITION BY
-- Rank orders for each customer based on amount from highest to lowest.

SELECT 
    *,
    RANK() OVER (
        PARTITION BY customer_id 
        ORDER BY amount DESC
    ) AS customer_rank
FROM orders;

-- DENSE_RANK()
-- Give a dense rank to all orders based on order amount.

-- SUM() OVER()
-- Display every order along with the total amount of all orders.

-- SUM() OVER(PARTITION BY)
-- Display every order along with the total amount spent by that customer.

-- AVG() OVER()
-- Display every order along with the average order amount.

-- AVG() OVER(PARTITION BY)
-- Display every order along with the average order amount for that customer.

-- SUM() OVER(ORDER BY)
-- Calculate a running total of order amounts based on order_date.
SELECT 
    *,
    SUM(amount) OVER (
        ORDER BY order_date
    ) AS running_total
FROM orders;





