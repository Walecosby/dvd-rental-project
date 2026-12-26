-- Films with at least 5 actors
SELECT f.title, COUNT(fa.actor_id) AS actor_count
FROM film f
JOIN film_actor fa ON fa.film_id = f.film_id
GROUP BY f.film_id, f.title
HAVING COUNT(fa.actor_id) >= 5
ORDER BY actor_count DESC, f.title;
