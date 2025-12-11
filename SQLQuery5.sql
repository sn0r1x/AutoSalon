-- 4. Какие машины нужно заказать (их нет в наличии)
SELECT 
    brand,    
    model,    
    class,    
    price  
FROM car
WHERE status != 'в наличии'  -- статус НЕ "в наличии"
ORDER BY brand, model;
GO