-- 3. Посчитать сколько всего продали за последний месяц
SELECT 
    SUM(s.sale_price) AS total_sales_last_month  -- складываем все цены продаж
FROM sale s
WHERE s.sale_date >= DATEADD(MONTH, -1, GETDATE());  -- берем продажи за последние 30 дней
GO