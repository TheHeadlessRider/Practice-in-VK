-- Разовый скрипт: обновляет уже загруженные демо-данные (заменяет плейсхолдерные
-- названия компаний на реальные, узнаваемые). Выполнять один раз на уже поднятом стенде.

UPDATE customers SET customer_name = 'Apple Inc.',             region = 'Cupertino' WHERE customer_id = 1;
UPDATE customers SET customer_name = 'Microsoft Corporation',  region = 'Redmond'   WHERE customer_id = 2;
UPDATE customers SET customer_name = 'Amazon.com Inc.',        region = 'Seattle'   WHERE customer_id = 3;
UPDATE customers SET customer_name = 'Tesla Inc.',             region = 'Austin'    WHERE customer_id = 4;
UPDATE customers SET customer_name = 'Samsung Electronics',    region = 'Seoul'     WHERE customer_id = 5;
