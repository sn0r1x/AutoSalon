-- 2. ѕоказать все сделки купли-продажи
SELECT 
    s.sale_id,                         
    c.brand + ' ' + c.model AS car,   
    cl.full_name AS client,        
    sm.full_name AS salesman,    
    s.sale_price,                      
    s.sale_date                        
FROM sale s                           
JOIN car c ON s.car_id = c.car_id     
JOIN client cl ON s.client_id = cl.client_id      -- присоедин€ем информацию о клиенте
JOIN salesman sm ON s.salesman_id = sm.salesman_id -- присоедин€ем информацию о продавце
ORDER BY s.sale_date DESC;              -- сортируем по дате, сначала новые
GO