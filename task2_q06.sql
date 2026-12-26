-- Customers who have spent more than $100
SELECT c.first_name || ' ' || c.last_name AS full_name,
       SUM(p.amount) AS total_paid
FROM payment p
JOIN customer c ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING SUM(p.amount) > 100
ORDER BY total_paid DESC;
