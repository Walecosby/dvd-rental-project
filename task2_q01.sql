-- Top 5 customers by total payment
SELECT c.first_name || ' ' || c.last_name AS full_name,
       SUM(p.amount) AS total_paid
FROM payment p
JOIN customer c ON c.customer_id = p.customer_id
GROUP BY c.customer_id
ORDER BY total_paid DESC
LIMIT 5;
