-- 1. Create Database

CREATE DATABASE ecommerce_sql;

USE ecommerce_sql;



CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

INSERT INTO customers VALUES
(101, 'Aarav Sharma', 'Delhi', 24),
(102, 'Priya Singh', 'Mumbai', 29),
(103, 'Rahul Verma', 'Bangalore', 32),
(104, 'Sneha Gupta', 'Delhi', 27),
(105, 'Rohan Mehta', 'Pune', 35),
(106, 'Ananya Rao', 'Hyderabad', 23),
(107, 'Vikas Kumar', 'Chennai', 41),
(108, 'Neha Kapoor', 'Mumbai', 30),
(109, 'Arjun Malhotra', 'Kolkata', 28),
(110, 'Isha Jain', 'Pune', 26);



CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO products VALUES
(201, 'Laptop', 'Electronics', 65000, 15),
(202, 'Smartphone', 'Electronics', 30000, 25),
(203, 'Headphones', 'Electronics', 2500, 50),
(204, 'Running Shoes', 'Fashion', 4500, 30),
(205, 'T-Shirt', 'Fashion', 1200, 80),
(206, 'Jeans', 'Fashion', 2500, 40),
(207, 'Office Chair', 'Furniture', 8500, 20),
(208, 'Study Table', 'Furniture', 12000, 10),
(209, 'Backpack', 'Accessories', 1800, 35),
(210, 'Watch', 'Accessories', 5000, 25);



CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    payment_method VARCHAR(30),
    order_status VARCHAR(30)
);

INSERT INTO orders VALUES
(301, 101, '2026-01-05', 'UPI', 'Delivered'),
(302, 102, '2026-01-08', 'Credit Card', 'Delivered'),
(303, 103, '2026-01-12', 'Debit Card', 'Delivered'),
(304, 104, '2026-01-15', 'UPI', 'Cancelled'),
(305, 105, '2026-01-20', 'Credit Card', 'Delivered'),
(306, 106, '2026-01-25', 'UPI', 'Delivered'),
(307, 107, '2026-02-01', 'Debit Card', 'Pending'),
(308, 108, '2026-02-05', 'Credit Card', 'Delivered'),
(309, 109, '2026-02-10', 'UPI', 'Delivered'),
(310, 110, '2026-02-15', 'Cash', 'Delivered'),
(311, 101, '2026-02-20', 'Credit Card', 'Delivered'),
(312, 102, '2026-02-22', 'UPI', 'Delivered'),
(313, 103, '2026-02-25', 'Credit Card', 'Cancelled'),
(314, 105, '2026-02-27', 'UPI', 'Delivered'),
(315, 108, '2026-03-01', 'Credit Card', 'Pending');



CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO order_details VALUES
(301, 201, 1),
(301, 203, 2),

(302, 202, 1),
(302, 210, 1),

(303, 204, 2),
(303, 205, 3),

(304, 207, 1),

(305, 208, 1),
(305, 209, 2),

(306, 203, 2),
(306, 205, 2),

(307, 201, 1),

(308, 202, 1),
(308, 206, 2),

(309, 210, 1),
(309, 209, 1),

(310, 205, 4),
(310, 204, 1),

(311, 201, 1),
(311, 209, 1),

(312, 203, 3),
(312, 210, 1),

(313, 202, 1),

(314, 207, 1),
(314, 205, 2),

(315, 208, 1);



-- basic join

-- Q1. Customer name, city, order ID, order date


SELECT 
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id;
    
    
    -- Q2. Show customer name, product name and quantity purchased.
    SELECT 
    c.customer_name,
    p.product_name,
    od.quantity
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id;
    
    -- Q3. Show:
-- customer_name
-- product_name
-- category
-- quantity
-- price

-- Use multiple JOINs.


select
 c.customer_name,
 p.product_name,
 p.category,
 od.quantity,
 p.price
 from customers c 
 join orders o 
 on c.customer_id = o.customer_id
 join order_details od
on o.order_id = od.order_id
join products p
on od.product_id = p.product_id;

-- Q4. Display all customers and their orders, including customers who have never ordered.

select
c.customer_name,
o.order_id
from
customers c
left join orders o
on c.customer_id = o.customer_id;


-- Q5. Find products that have never been ordered.
-- Hint:
-- LEFT JOIN
-- WHERE order_id IS NULL

select
p.product_name
from
products p
left join order_details od
on p.product_id = od.product_id
where p.product_id is null;

-- Q6. Create a customer spending category.
-- Calculate total spending for each customer and classify:
-- Spending	Category
-- >= ₹50,000	Premium
-- >= ₹20,000	Gold
-- >= ₹10,000	Silver
-- < ₹10,000	Basic
-- Use:
-- CASE
--     WHEN ...
--     THEN ...
-- END

SELECT 
    c.customer_name,
    SUM(od.quantity * p.price) AS total_spending,
    CASE
    WHEN SUM(od.quantity * p.price) >= 50000 THEN "Premium"
    WHEN SUM(od.quantity * p.price) >= 20000 THEN "Gold"
    WHEN SUM(od.quantity * p.price) >= 10000 THEN "Silver"
    else "Basic"
    end as customer_spending 
    from 
    customers c
    join orders o
    ON c.customer_id = o.customer_id
    join order_details od
    ON o.order_id = od.order_id
    join products p 
  on od.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;


-- Q7. Categorize products according to price.
-- Price	Category
-- >= 50,000	Expensive
-- >= 10,000	Medium
-- >= 2,000	Affordable
-- < 2,000	Budget

SELECT
    product_name,
    price,
    CASE
        WHEN price >= 50000 THEN "Expensive"
        WHEN price >= 10000 THEN "Medium"
        WHEN price >= 20000 THEN "Affordable"
        ELSE "Budget"
    END AS price_category
FROM products;


-- Q8. Categorize customers by age.
-- Age >= 40       → Senior
-- Age 30–39       → Adult
-- Age 20–29       → Young
-- Output:
-- customer_name
-- age
-- age_group

SELECT
    c.customer_name,
    c.age,
    case
        when age >= 40 THEN "Senior"
        when age >= 30 THEN "Adult"
        when age >= 20 THEN "Young"
        ELSE "Other"
    END AS age_group
FROM customers c;


-- Q9. Categorize orders based on status.
-- Delivered → Completed
-- Pending   → In Progress
-- Cancelled → Failed

select
o.order_id,
o.order_status,
case
when
o.order_status = "Delivered" then "Completed"
when
o.order_status = "Pending" then "In Progress"
when
o.order_status = "Cancelled" then "Failed"
else "others"
end as order_cetegory
from orders o;


-- Q10. Calculate total sales for each customer.
-- Formula:
-- quantity × price
-- Output:
-- customer_name
-- total_sales

SELECT
    c.customer_name,
    SUM(od.quantity * p.price) AS total_sales
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;

-- Q11. Find total sales by product category.
-- Output:
-- category | total_sales

SELECT
    p.category,
    SUM(od.quantity * p.price) AS total_sales
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.category;


-- Q12. Find total quantity sold for each product.
-- Output:
-- product_name | total_quantity

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name;


-- Q13. Find the number of orders placed by each customer.
-- Output:
-- customer_name | total_orders

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- Q14. Find average product price for each category.
-- category | average_price

SELECT
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category;

-- Q15. Find customer spending and classify customers.
-- Output:
-- customer_name
-- total_spending
-- customer_segment

SELECT
    c.customer_name,
    SUM(od.quantity * p.price) AS total_spending,
    CASE
      WHEN SUM(od.quantity * p.price) >= 50000 THEN "Premium"
    WHEN SUM(od.quantity * p.price) >= 20000 THEN "Gold"
    WHEN SUM(od.quantity * p.price) >= 10000 THEN "Silver"
    else "Basic"
     END AS customer_segment
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;

-- Q16. Calculate order value and classify each order.
-- >= ₹50,000 → High Value
-- >= ₹20,000 → Medium Value
-- < ₹20,000  → Low Value

SELECT
    c.customer_name,
    SUM(od.quantity * p.price) AS total_spending,
    CASE
    WHEN SUM(od.quantity * p.price) >= 50000 THEN "High Value"
	WHEN SUM(od.quantity * p.price) >= 20000 THEN "Medium Value"
	ELSE "Low Value"
	END AS order_category
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
GROUP BY o.order_id, c.customer_name;

-- Q17. Calculate category revenue and classify categories.
-- Revenue >= 50000 → High Revenue
-- Revenue >= 20000 → Medium Revenue
-- Revenue < 20000  → Low Revenue

SELECT
    p.category,
    SUM(od.quantity * p.price) AS revenue,
    CASE
        WHEN SUM(od.quantity * p.price) >= 50000 THEN 'High Revenue'
        WHEN SUM(od.quantity * p.price) >= 20000 THEN 'Medium Revenue'
        ELSE 'Low Revenue'
    END AS revenue_category
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.category;

-- Q18. Find customers who spent more than ₹20,000.
-- Use:
-- GROUP BY
-- HAVING

select c.customer_name,
SUM(od.quantity * p.price) AS total_spending
from customers c 
join orders o 
 ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
    group by c.customer_name,c.customer_id
    having 
    SUM(od.quantity * p.price) >= 20000;

-- Q19. Find product categories with average price greater than ₹5,000.

SELECT
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 5000;

-- Q20. Find customers who placed at least 2 orders.

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >= 2;

-- Q21. Find products whose total quantity sold is greater than 3.

SELECT 
    p.product_name, SUM(od.quantity) AS total_quantity
FROM
    products p
        JOIN
    order_details od ON p.product_id = od.product_id
GROUP BY p.product_id , p.product_name
HAVING SUM(od.quantity) > 3;

-- Q22. Find cities having more than 1 customer.
SELECT
    city,
    COUNT(customer_id) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(customer_id) > 1;

-- Q35. Calculate revenue separately for each payment method.
-- Output:
-- payment_method
-- total_revenue

select o.payment_method,
    SUM(od.quantity * p.price) AS total_revenue
    from orders o 
    JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
    group by o.payment_method;
    
 
 -- Q36. Calculate:
-- Delivered Revenue
-- Cancelled Revenue
-- Pending Revenue
-- using CASE.
 
select 
sum(case 
when orders.order_status = "delivered" then order_details.quantity*products.price else 0
end) as deliverd_revenue,
sum(case 
when  orders.order_status = "cancelled" then order_details.quantity*products.price else 0
end) as cancelled_revenue,
sum(case 
when  orders.order_status = "pending" then order_details.quantity*products.price else 0
end) as pending_revenue
from orders
join order_details on orders.order_id = order_details.order_id
join products on order_details.product_id = products.product_id;

-- Q37. Calculate the percentage of orders that were Delivered.
-- Hint:
-- SUM(CASE WHEN ... THEN 1 ELSE 0 END)
  
  select 
  sum(case 
when orders.order_status = "delivered" then 1 else 0
end) *100/count(*) as dillivered_percentage
from orders;

-- Q38. Create a customer loyalty level.
-- Based on number of orders:
-- 3+ orders → VIP
-- 2 orders  → Regular
-- 1 order   → New
-- 🏆 Interview Challenge
-- Try this without looking at the answer:

select 
c.customer_name,
count(o.order_id) as no_of_orders,
case

when count(o.order_id)>=3 then "VIP"
when count(o.order_id)>=2 then "REGULAR"
when count(o.order_id)<=2 then "NEW"
END AS loyalty_level
from customers c
JOIN orders o
    ON c.customer_id = o.customer_id
    group by c.customer_name;
    
    -- Q39.-- Find the top 3 customers by total spending, considering only Delivered orders.
-- Output:
-- customer_name
-- city
-- total_orders
-- total_spending
-- customer_segment
-- Use:
-- JOIN
-- WHERE
-- GROUP BY
-- CASE
-- ORDER BY
-- LIMIT


select customers.customer_name,city,
COUNT(DISTINCT orders.order_id) AS total_orders,
sum(order_details.quantity*products.price) as total_spending,
case 
when count(orders.order_id)>=3 then "VIP"
when count(orders.order_id)=2 then"Regular"
when count(orders.order_id)<2 then "new"
end as cus_segment
from customers
join orders on customers.customer_id = orders.customer_id
join order_details on orders.order_id = order_details.order_id
join products on order_details.product_id = products.product_id
where orders.order_status = "Delivered"
group by customers.customer_name,customers.city
order by count(orders.order_status) desc
limit 3;


-- Create a complete customer report:
-- Customer Name
-- City
-- Age
-- Total Orders
-- Delivered Orders
-- Cancelled Orders
-- Total Quantity Purchased
-- Total Spending
-- Average Order Value
-- Customer Segment
-- This one combines almost everything:
-- JOIN
-- CASE
-- GROUP BY
-- COUNT
-- SUM
-- AVG
-- WHERE
-- HAVING
-- Recommended learning order



SELECT
    c.customer_name,
    c.city,
    c.age,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(
        DISTINCT 
        CASE
            WHEN o.order_status = 'Delivered'
            THEN o.order_id
        END
    ) AS delivered_orders,

    COUNT(
        DISTINCT 
        CASE
            WHEN o.order_status = 'Cancelled'
            THEN o.order_id
        END
    ) AS cancelled_orders,

    SUM(od.quantity) AS total_quantity_purchased,

    SUM(
        CASE
            WHEN o.order_status = 'Delivered'
            THEN od.quantity * p.price
            ELSE 0
        END
    ) AS total_spending,

    ROUND(
        SUM(
            CASE
                WHEN o.order_status = 'Delivered'
                THEN od.quantity * p.price
                ELSE 0
            END
        ) /
        NULLIF(
            COUNT(
                DISTINCT CASE
                    WHEN o.order_status = 'Delivered'
                    THEN o.order_id
                END
            ),
            0
        ),
        2
    ) AS average_order_value,

    CASE
        WHEN SUM(
            CASE
                WHEN o.order_status = 'Delivered'
                THEN od.quantity * p.price
                ELSE 0
            END
        ) >= 50000
            THEN 'Premium'

        WHEN SUM(
            CASE
                WHEN o.order_status = 'Delivered'
                THEN od.quantity * p.price
                ELSE 0
            END
        ) >= 20000
            THEN 'Gold'

        WHEN SUM(
            CASE
                WHEN o.order_status = 'Delivered'
                THEN od.quantity * p.price
                ELSE 0
            END
        ) >= 10000
            THEN 'Silver'

        ELSE 'Basic'
    END AS customer_segment

FROM customers c

LEFT JOIN orders o
    ON c.customer_id = o.customer_id

LEFT JOIN order_details od
    ON o.order_id = od.order_id

LEFT JOIN products p
    ON od.product_id = p.product_id

GROUP BY
    c.customer_id,
    c.customer_name,
    c.city,
    c.age ;
    
   --  1. Customer Spending Segmentation
-- Write a SQL query to display each customer's:
-- Customer ID and customer name
-- City
-- Total spending on Delivered orders
-- Customer segment using CASE:
-- Premium Customer if total spending is greater than ₹60,000
-- Regular Customer if total spending is between ₹20,000 and ₹60,000
-- Low Value Customer if total spending is below ₹20,000
-- Interview challenge: Use joins between customers, orders, order_details, and products. Group the results by customer.

 select
 c.customer_name,
 c.customer_id,
 c.city,
    CASE
         WHEN SUM(od.quantity * p.price) >= 60000 THEN "Premium"
    WHEN SUM(od.quantity * p.price) between 20000 and 60000 THEN "REGULAR"
    WHEN SUM(od.quantity * p.price) < 20000 THEN "LOW VALUE" 
    end as "customer_segment"
     from 
    customers c
    join orders o
    ON c.customer_id = o.customer_id
    join order_details od
    ON o.order_id = od.order_id
    join products p 
  on od.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name,c.city;
     
     
     
 


-- 2. Category Revenue and Performance Classification
-- Find the revenue generated by each product category from Delivered orders.
-- Display:
-- Category
-- Total quantity sold
-- Total revenue
-- Average product price
-- Category performance using CASE:
-- High Revenue if total revenue is greater than ₹50,000
-- Medium Revenue if total revenue is between ₹20,000 and ₹50,000
-- Low Revenue otherwise
-- Interview challenge: Join products, order_details, and orders. Group by category and calculate revenue using quantity × price.

select products.category,sum(order_details.quantity),avg(products.price),
    case
    when SUM(order_details.quantity * products.price) > 50000 then "High_Revenue" 
	when SUM(order_details.quantity * products.price)  between  20000 and 50000 then "Medium_Revenue"
    else "Low_revenue"
    end as "revenue" from orders
    join order_details on orders.order_id = order_details.order_id
         join products on order_details.product_id = products.product_id
         where order_status ="Delivered"
         group by products.category;
         
-- 3. City-wise Customer Order Analysis
-- Write a query to analyze customer orders by city.
-- Display:
-- City
-- Number of customers
-- Number of delivered orders
-- Total revenue
-- Customer order classification using CASE:
-- High Activity if delivered orders are greater than 2
-- Medium Activity if delivered orders are exactly 2
-- Low Activity otherwise
-- Only include cities where the city name contains the letter a.
-- Interview challenge: Use JOIN, LIKE, GROUP BY, and CASE.

select customers.city,count( distinct customers.customer_id) total_customer,count(distinct order_details.order_id) 
    as delivered_order,
	SUM(order_details.quantity * products.price) as revnue,
    case
    when count(order_details.order_id) >2 then "High"
     when count(order_details.order_id) = 2 then "mediam" 
     else "low"
    end as "classification"
    from customers
     join orders on customers.customer_id = orders.customer_id
          join order_details on orders.order_id = order_details.order_id
            join products on order_details.product_id = products.product_id
    where 
            orders.order_status = 'Delivered' and 
            customers.city like "%a%"
            group by customers.city;
            
    
   --  4. Product Demand and Stock Classification
-- Identify products based on their sales and available stock.
-- Display:
-- Product ID
-- Product name
-- Category
-- Total quantity sold in Delivered orders
-- Current stock
-- Stock status using CASE:
-- Out of Stock Risk if stock is less than 20 and quantity sold is greater than 2
-- High Demand if quantity sold is greater than 3
-- Normal Stock otherwise
-- Include products that have never been ordered.
-- Interview challenge: Use LEFT JOIN to retain products without orders, and group by product details

select products.product_id, products.product_name, products.category,sum(
 order_details.quantity) as delivered_quantity,
sum(products.stock),
case
when sum(products.stock)< 20 
and sum(order_details.quantity)> 2 then "Out_of_Stock Risk"
when 
sum(order_details.quantity)> 3 then "High_Demand"
else "normal_stocks"
end
as "Stock_status"
from products
left join
order_details on products.product_id=order_details.product_id
  join orders on  order_details.order_id=orders.order_id 
where orders.order_status ="Delivered"
group by products.product_id, products.product_name, products.category; +


   
 --    5. Payment Method Revenue Classification
-- Analyze revenue by payment method for Delivered orders.
-- Display:
-- Payment method
-- Number of delivered orders
-- Total revenue
-- Average order revenue
-- Payment performance using CASE:
-- Top Performing if total revenue is greater than ₹70,000
-- Moderate Performing if total revenue is between ₹30,000 and ₹70,000
-- Low Performing otherwise
-- Only include payment methods whose names contain the letter a.
-- Interview challenge: Join orders, order_details, and products; group by payment method and use LIKE and CASE.
    
    select orders.payment_method,
COUNT(DISTINCT 
CASE
            WHEN orders.order_status = 'Delivered' THEN orders.order_id 
            end) as total_deliverd,
            SUM(order_details.quantity * products.price) as revnue,
             avg(order_details.quantity * products.price) as avg_revnue,
            case
    when SUM(order_details.quantity * products.price) > 70000 then "High_Revenue" 
	when SUM(order_details.quantity * products.price)  between  30000 and 70000 then "Medium_Revenue"
    else "Low_revenue"
    end as payment_performance from orders
      join order_details on orders.order_id = order_details.order_id
         join products on order_details.product_id = products.product_id
            where 
            orders.order_status = 'Delivered' and 
            orders.payment_method  like "%a%"
            group by orders.payment_method;a
            
            
            n
            
             
    


  

    



        









    
    
    