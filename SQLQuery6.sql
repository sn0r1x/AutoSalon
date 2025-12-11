-- 5. Показать всех клиентов
SELECT 
    client_id,   
    full_name,    
    email,        
    phone,          
    address    
FROM client
ORDER BY full_name;  -- сортируем по фамилии/имени
GO