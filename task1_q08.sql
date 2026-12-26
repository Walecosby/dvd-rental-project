-- 10 longest films (ties sorted by title)
SELECT title, length
FROM film
ORDER BY length DESC, title
LIMIT 10;
