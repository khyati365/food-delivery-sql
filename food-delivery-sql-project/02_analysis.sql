-- Q1. Which delivered orders are above the average delivered order value?
SELECT order_id, customer_id, amount
FROM orders
WHERE status = 'Delivered'
  AND amount > (SELECT AVG(amount) FROM orders WHERE status = 'Delivered')
ORDER BY amount DESC;

-- Q2. Which customers never had a delivered order?
SELECT customer_name, city
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM orders
    WHERE status = 'Delivered' AND customer_id IS NOT NULL
);

-- Q3. What is the revenue of each restaurant?
SELECT r.restaurant_name, s.total_orders, s.revenue
FROM restaurants r
JOIN (
    SELECT restaurant_id, COUNT(*) AS total_orders, SUM(amount) AS revenue
    FROM orders
    WHERE status = 'Delivered'
    GROUP BY restaurant_id
) s ON s.restaurant_id = r.restaurant_id
ORDER BY s.revenue DESC;

-- Q4. Who is the top spending customer?
SELECT c.customer_name, t.total_spent
FROM customers c
JOIN (
    SELECT customer_id, SUM(amount) AS total_spent
    FROM orders
    WHERE status = 'Delivered'
    GROUP BY customer_id
) t ON t.customer_id = c.customer_id
WHERE t.total_spent = (
    SELECT MAX(total_spent)
    FROM (
        SELECT SUM(amount) AS total_spent
        FROM orders
        WHERE status = 'Delivered'
        GROUP BY customer_id
    ) x
);

-- Q5. What are the monthly revenue and cancellation rate?
SELECT order_month,
       SUM(revenue) AS revenue,
       CAST(100.0 * SUM(cancelled) / COUNT(*) AS DECIMAL(5,2)) AS cancel_pct
FROM (
    SELECT MONTH(order_date) AS order_month,
           CASE WHEN status = 'Delivered' THEN amount ELSE 0 END AS revenue,
           CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END AS cancelled
    FROM orders
) m
GROUP BY order_month
ORDER BY order_month;
