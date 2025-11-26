SELECT 
    customer_id,
    SUM(amount) AS tong_tien,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS hang
FROM payment
GROUP BY customer_id
ORDER BY tong_tien DESC;
