-- Customers in Canada with city and email
SELECT c.first_name || ' ' || c.last_name AS full_name,
       ci.city,
       c.email
FROM customer c
JOIN address a ON a.address_id = c.address_id
JOIN city ci ON ci.city_id = a.city_id
JOIN country co ON co.country_id = ci.country_id
WHERE co.country = 'Canada'
ORDER BY full_name;
