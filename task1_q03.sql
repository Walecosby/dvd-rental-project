-- PG and PG-13 films in reverse alphabetical order
SELECT title, rating
FROM film
WHERE rating IN ('PG', 'PG-13')
ORDER BY title DESC;
