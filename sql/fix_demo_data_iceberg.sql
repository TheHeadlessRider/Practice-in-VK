-- Обновляет region в уже загруженной Iceberg-таблице orders в соответствии
-- с новыми названиями/регионами клиентов (демонстрирует UPDATE поверх Iceberg v2).

UPDATE iceberg.demo.orders SET region = 'Cupertino' WHERE customer_id = 1;
UPDATE iceberg.demo.orders SET region = 'Redmond'   WHERE customer_id = 2;
UPDATE iceberg.demo.orders SET region = 'Seattle'   WHERE customer_id = 3;
UPDATE iceberg.demo.orders SET region = 'Austin'    WHERE customer_id = 4;
UPDATE iceberg.demo.orders SET region = 'Seoul'     WHERE customer_id = 5;
