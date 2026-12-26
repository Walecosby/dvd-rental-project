-- Categories whose average length beats the overall average
SELECT c.name AS category,
       ROUND(AVG(f.length), 2) AS avg_length
FROM category c
JOIN film_category fc ON fc.category_id = c.category_id
JOIN film f ON f.film_id = fc.film_id
GROUP BY c.category_id, c.name
HAVING AVG(f.length) > (SELECT AVG(length) FROM film)
ORDER BY avg_length DESC;
