-- Average payment per month, newest first
SELECT TO_CHAR(DATE_TRUNC('month', payment_date), 'YYYY-MM') AS month,
       ROUND(AVG(amount), 2) AS average_payment
FROM payment
GROUP BY DATE_TRUNC('month', payment_date)
ORDER BY DATE_TRUNC('month', payment_date) DESC;
