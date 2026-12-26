-- Staff member who processed the most money
SELECT st.first_name || ' ' || st.last_name AS staff_name,
       SUM(p.amount) AS total_processed
FROM payment p
JOIN staff st ON st.staff_id = p.staff_id
GROUP BY st.staff_id
ORDER BY total_processed DESC
LIMIT 1;
