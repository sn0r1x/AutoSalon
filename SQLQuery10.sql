-- 9. Какие машины не могут продать больше года
SELECT 
    brand,      
    model,   
    year,     
    class,  
    color,      
    price,  
    status,        
    date_added,    
    DATEDIFF(DAY, date_added, GETDATE()) AS days_in_salon -- сколько дней в салоне
FROM car
WHERE status = 'в наличии' -- еще не продана
  AND date_added <= DATEADD(YEAR, -1, GETDATE()) -- привезли больше года назад
ORDER BY date_added; -- сортируем по дате добавления
GO