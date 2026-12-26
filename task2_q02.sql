-- Top 3 most rented film categories
SELECT cat.name AS category, COUNT(r.rental_id) AS rental_count
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film_category fc ON fc.film_id = i.film_id
JOIN category cat ON cat.category_id = fc.category_id
GROUP BY cat.category_id, cat.name
ORDER BY rental_count DESC
LIMIT 3;
