SELECT 
    customer_id,
    rental_date AS NgayThueHienTai,
    LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date) AS NgayThueTruocDo,
    DATEDIFF(
        rental_date, 
        LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date)
    ) AS SoNgayChenhLech
FROM rental
ORDER BY customer_id, rental_date;
