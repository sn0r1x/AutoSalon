-- 6. ѕоказать все покупки конкретного человека
SELECT 
    c.brand + ' ' + c.model AS car,  
    s.sale_date,               
    s.sale_price,              
    s.payment_method,             
    sm.full_name AS salesman        
FROM sale s
JOIN car c ON s.car_id = c.car_id
JOIN salesman sm ON s.salesman_id = sm.salesman_id
WHERE s.client_id = 3;  -- здесь указываем номер клиента
GO