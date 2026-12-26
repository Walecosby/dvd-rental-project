-- Rentals per customer, highest first
SELECT c.first_name || ' ' || c.last_name AS full_name,
       COUNT(r.rental_id) AS rental_count
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY rental_count DESC, full_name;
