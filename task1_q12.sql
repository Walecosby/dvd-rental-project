-- Total paid and payment count per customer
SELECT c.first_name || ' ' || c.last_name AS full_name,
       SUM(p.amount) AS total_paid,
       COUNT(p.payment_id) AS payment_count
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_paid DESC, full_name;
