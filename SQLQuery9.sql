-- 8. Какие машины сейчас есть в салоне
SELECT 
    brand,   
    model,    
    year,      
    class,    
    color,   
    price   
FROM car
WHERE status = 'в наличии'  -- только те, что в наличии
ORDER BY brand, model;
GO