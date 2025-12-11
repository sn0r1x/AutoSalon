-- 7. —колько каждый продавец продал за мес€ц
SELECT 
    sm.full_name,                    
    SUM(s.sale_price) AS total_sales   
FROM sale s
JOIN salesman sm ON s.salesman_id = sm.salesman_id
WHERE s.sale_date >= DATEADD(MONTH, -1, GETDATE())  -- только последний мес€ц
GROUP BY sm.salesman_id, sm.full_name  -- группируем по продавцам
ORDER BY total_sales DESC;              -- сортируем по сумме продаж (сначала лучшие)
GO