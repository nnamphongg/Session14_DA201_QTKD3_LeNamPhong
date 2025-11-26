SELECT 
    customer_id,
    payment_id,
    payment_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY customer_id 
        ORDER BY payment_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS tong_tien_tich_luy
FROM payment
ORDER BY customer_id, payment_date;
