SELECT 
    payment_id,
    customer_id,
    amount,
    SUM(amount) OVER (PARTITION BY customer_id) AS tong_tien_khach_hang
FROM payment;
