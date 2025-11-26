SELECT 
    payment_id,
    customer_id,
    amount,
    AVG(amount) OVER (PARTITION BY customer_id) AS avg_amount,
    CASE 
        WHEN amount > AVG(amount) OVER (PARTITION BY customer_id) 
             THEN N'Trên trung bình'
        ELSE N'Dưới trung bình'
    END AS phan_loai
FROM payment;
