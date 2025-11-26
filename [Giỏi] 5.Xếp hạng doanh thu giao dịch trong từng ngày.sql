SELECT 
    DATE(payment_date) AS Ngay,
    payment_id,
    customer_id,
    amount,
    RANK() OVER (
        PARTITION BY DATE(payment_date) 
        ORDER BY amount DESC
    ) AS ThuHangTrongNgay
FROM payment
ORDER BY Ngay, ThuHangTrongNgay;
