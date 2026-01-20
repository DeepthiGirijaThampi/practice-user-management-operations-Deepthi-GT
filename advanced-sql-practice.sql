-- Select queries to everything from both the tables
select * from orders;
select * from customers;
-- Task 1 : Join customers and orders
SELECT * FROM customers 
JOIN orders ON customers.id = orders.customer_id;
-- Task 2 : Total amount spent by each customer
SELECT customer_id, SUM(total_amount) AS amount_spent
FROM orders
GROUP BY customer_id;
-- Task 3 : Orders greater than $150
SELECT *
FROM orders
WHERE total_amount > 150;
-- Task 4 : Customers with more than 1 order
SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
-- Task 5: Subquery 
SELECT *
FROM orders
WHERE customer_id IN (
    SELECT customer_id
    FROM customers
);