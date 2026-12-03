use window_functions_practice;
-- SQL Practice Questions — NO SUBQUERY / NO CTE

-- 1. Aggregate Functions

-- Q1. Find the total salary of all employees.

select sum(salary)
as total_salary
from employees;

-- Q2. Find the average salary of all employees.

select avg(salary)
as avg_salary
from employees;

-- Q3. Find the maximum salary in the company.

select max(salary)
as max_salary
from employees;

-- Q4. Find the minimum salary in the company.

select min(salary)
as minum_salary
from employees;

-- Q5. Count the total number of employees.

select count(employee_id)
as total_emp
from employees;


-- Q6. Find the total salary for each department.

select
e.department, sum(e.salary)
as total_salary
from employees e
group by e.department;


-- Q7. Find the average salary for each department.

select
e.department, avg(e.salary)
as avg_salary
from employees e
group by e.department;

-- Q8. Find the highest salary in each department.

select
e.department, max(e.salary)
as highest_salary
from employees e
group by e.department
limit 3;


-- Q9. Find the lowest salary in each department.

select
e.department, min(e.salary)
as lowest_salary
from employees e
group by e.department;

-- Q10. Count employees in each department.

select
e.department, count(e.employee_id)
as total_salary
from employees e
group by e.department;

-- Q11. Find departments having more than 4 employees.

select
e.department, count(e.employee_id)
as total_salary
from employees e
group by e.department
having count(e.employee_id)>4;

-- Q12. Find departments where the average salary is greater than ₹70,000.

select
e.department, avg(e.salary)
as avg_salary
from employees e
group by e.department
having avg(e.salary)>70000;



-- 2. CASE

-- Q13. Display employee name, salary, and salary category:

-- >= 90000 → Very High
-- >= 70000 → High
-- >= 60000 → Medium
-- Otherwise → Low

select
name,
salary,
case
when salary>= 90000 then "Very High"
when salary>= 70000 then "High"
when salary>= 60000 then "medium"
else"low"
end as salary_category
from employees;

-- Q14. Display employee name and classify employees based on salary:

-- >= 80000 → Senior
-- >= 60000 → Mid-Level
-- Otherwise → Junior

select
name,
salary,
case
when salary>= 80000 then "seniour"
when salary>= 70000 then "mid_level"
else "juniour"
end as "clasify_employ"
from employees;


-- Q15. Display employee name and joining year category:

-- Before 2022 → Experienced
-- 2022–2023 → Mid Level
-- 2024 → Recent Joiner

select
name,
salary,
joining_date,
case
when date(joining_date) then "seniour"
when salary>= 70000 then "mid_level"
else "juniour"
end as "clasify_employ"
from employees;


-- Q16. Display employee name, department, and salary status:

-- Salary >= 75000 → Good
-- Salary < 75000 → Needs Improvement
-- 3. ROW_NUMBER()

select
name,
depeartment,
joining_date;



-- Q17. Assign a unique row number to all employees according to salary from highest to lowest.

select
salary,
name,
row_number()
over(order by salary desc)
from employees;

-- Q18. Assign a row number to employees separately within each department.

select
salary,
name,
department,
row_number() over
(partition by department order by salary desc)
from employees;

-- Q19. Assign row numbers within each department based on joining date from oldest to newest.

select
salary,
name,
department
joining_date,
row_number() over
(partition by department order by joining_date desc)
from employees;

-- Q20. Assign row numbers to orders for each customer based on order date.

select
o.customer_id,
o.order_date,
row_number() over
(partition by customer_id order by order_date desc)
as row_num
from orders o;

-- Q21. Assign row numbers to orders for each customer based on amount from highest to lowest.

select
o.customer_id,
o.order_date,
o.amount,
row_number() over
(partition by customer_id order by amount desc)
as row_num
from orders o;


-- 4. RANK()

-- Q22. Rank all employees according to salary from highest to lowest.

select
e.employee_id,
e.salary,
rank() over (order by salary desc)
as rnk
from employees e;




-- Q23. Rank employees separately within each department according to salary.

select
e.employee_id,
e.salary,
department,
rank() over ( partition by department order by salary desc)
as rnk
from employees e;

-- Q24. Rank all orders according to amount from highest to lowest.

select
order_id,
amount,
rank() over (order by amount desc)
as rnk
from orders o;

-- Q25. Rank orders separately for each customer according to amount.

select 
order_id,


-- Q26. Rank employees within each department according to joining date.

-- 5. DENSE_RANK()

-- Q27. Dense-rank all employees according to salary.

-- Q28. Dense-rank employees within each department according to salary.

-- Q29. Dense-rank orders according to amount.

-- Q30. Dense-rank orders separately for each customer.

-- Q31. Dense-rank employees within each department according to joining date.

-- 6. LAG()

-- Q32. Display each employee's salary and the previous employee's salary when ordered by salary.

-- Q33. Display each employee's salary and previous salary within their department.

-- Q34. Calculate the difference between current salary and previous salary within each department.

-- Q35. Display each customer's order amount and previous order amount.

-- Q36. Calculate the difference between current order amount and previous order amount for each customer.

-- 7. LEAD()

-- Q37. Display each employee's salary and next employee's salary.

-- Q38. Display each employee's salary and next salary within their department.

-- Q39. Display each customer's order amount and next order amount.

-- Q40. Calculate the difference between current order amount and next order amount.

-- Q41. Display each customer's order date and next order date.

-- 8. Multiple Window Functions

-- Q42. Display:

-- Employee name
-- Department
-- Salary
-- ROW_NUMBER()
-- RANK()
-- DENSE_RANK()

-- for employees within each department.

-- Q43. Display:

-- Customer ID
-- Order ID
-- Amount
-- ROW_NUMBER()
-- RANK()
-- DENSE_RANK()

-- for each customer's orders.

-- Q44. Display employee salary along with:

-- Previous salary using LAG()
-- Next salary using LEAD()

-- Q45. Display customer orders along with:

-- Previous order amount
-- Current order amount
-- Next order amount

-- using LAG() and LEAD().

-- 9. CASE + Window Functions

-- Q46. Rank employees within each department using RANK() and classify:

-- Rank 1 → Top
-- Rank 2 → Second
-- Rank 3 → Third
-- Others → Other

-- Q47. Use DENSE_RANK() within each department and classify:

-- Rank 1 → Gold
-- Rank 2 → Silver
-- Rank 3 → Bronze
-- Others → Participant

-- Q48. Use ROW_NUMBER() within each department and classify:

-- Row 1 → Department Topper
-- Others → Employee

-- Q49. Use LAG() and CASE to display:

-- Current salary > Previous salary → Higher
-- Current salary < Previous salary → Lower
-- Current salary = Previous salary → Same

-- Q50. Use LEAD() and CASE to classify the current employee:

-- Current salary > Next salary → Higher
-- Current salary < Next salary → Lower
-- Current salary = Next salary → Same