SELECT 
    title,
    rating,
    length,
    RANK() OVER (PARTITION BY rating ORDER BY length DESC) AS thu_hang_do_dai
FROM film
ORDER BY rating, thu_hang_do_dai;
