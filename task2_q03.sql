-- Average days a film was kept, per category (returned rentals only)
SELECT cat.name AS category,
       ROUND(AVG(EXTRACT(EPOCH FROM (r.return_date - r.rental_date)) / 86400), 2) AS avg_days
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film_category fc ON fc.film_id = i.film_id
JOIN category cat ON cat.category_id = fc.category_id
WHERE r.return_date IS NOT NULL
GROUP BY cat.category_id, cat.name
ORDER BY avg_days DESC;
