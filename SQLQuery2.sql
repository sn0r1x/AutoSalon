-- 1. Показать все машины, которые есть в базе
SELECT 
    brand,        
    model,    
    year,        
    class,      
    color,     
    price,     
    status          
FROM car
ORDER BY brand, model;  -- сортируем сначала по марке, потом по модели
GO