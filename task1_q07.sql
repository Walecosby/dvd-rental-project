-- Ratings with at least 200 films
SELECT rating, COUNT(*) AS film_count
FROM film
GROUP BY rating
HAVING COUNT(*) >= 200
ORDER BY film_count DESC;
