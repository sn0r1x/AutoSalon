-- 1. Создание главного ключа базы данных
CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'AutoSalonMasterKey123!';
GO
-- 2. Создание сертификата для шифрования
CREATE CERTIFICATE AutoSalonCertificate 
WITH SUBJECT = 'Certificate for AutoSalon data encryption';
GO
-- 3. Создание симметричного ключа на основе сертификата
CREATE SYMMETRIC KEY AutoSalonSymmetricKey 
WITH ALGORITHM = AES_256 
ENCRYPTION BY CERTIFICATE AutoSalonCertificate;
GO
-- 4. Добавляем зашифрованный столбец для хранения паспортных данных клиентов
ALTER TABLE client 
ADD passport_data_encrypted VARBINARY(256);
GO
-- 5. Шифруем тестовые паспортные данные для клиентов
OPEN SYMMETRIC KEY AutoSalonSymmetricKey 
DECRYPTION BY CERTIFICATE AutoSalonCertificate;
-- Обновляем данные, шифруя паспортные данные
UPDATE client 
SET passport_data_encrypted = EncryptByKey(Key_GUID('AutoSalonSymmetricKey'), '4505 123456')
WHERE client_id = 1;

UPDATE client 
SET passport_data_encrypted = EncryptByKey(Key_GUID('AutoSalonSymmetricKey'), '4510 654321')
WHERE client_id = 2;

UPDATE client 
SET passport_data_encrypted = EncryptByKey(Key_GUID('AutoSalonSymmetricKey'), '4520 987654')
WHERE client_id = 3;

CLOSE SYMMETRIC KEY AutoSalonSymmetricKey;
GO
-- 6. Демонстрация работы шифрования: сравниваем оригинальные и зашифрованные данные
SELECT 
    client_id,
    full_name,
    phone,
    passport_data_encrypted AS encrypted_data,
    '********' AS decrypted_data_placeholder
FROM client
WHERE passport_data_encrypted IS NOT NULL;
GO

