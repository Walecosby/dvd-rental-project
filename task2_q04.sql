-- Monthly revenue per store for the most recent payment year
SELECT s.store_id,
       TO_CHAR(DATE_TRUNC('month', p.payment_date), 'YYYY-MM') AS month,
       SUM(p.amount) AS revenue
FROM payment p
JOIN staff st ON st.staff_id = p.staff_id
JOIN store s ON s.store_id = st.store_id
WHERE DATE_TRUNC('year', p.payment_date) =
      (SELECT DATE_TRUNC('year', MAX(payment_date)) FROM payment)
GROUP BY s.store_id, DATE_TRUNC('month', p.payment_date)
ORDER BY s.store_id, DATE_TRUNC('month', p.payment_date);
