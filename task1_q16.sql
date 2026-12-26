-- Total payments per store
SELECT s.store_id, SUM(p.amount) AS total_amount
FROM payment p
JOIN staff st ON st.staff_id = p.staff_id
JOIN store s ON s.store_id = st.store_id
GROUP BY s.store_id
ORDER BY total_amount DESC;
