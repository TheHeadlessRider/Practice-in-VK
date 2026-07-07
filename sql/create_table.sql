-- Выполнять по очереди через Trino CLI/UI (catalog: iceberg)

-- 1. Создаём схему (namespace) с расположением в бакете warehouse
CREATE SCHEMA IF NOT EXISTS iceberg.demo
WITH (location = 's3://warehouse/demo');

-- 2. Создаём Iceberg-таблицу orders, партиционированную по дню
CREATE TABLE IF NOT EXISTS iceberg.demo.orders (
    order_id    BIGINT,
    customer_id BIGINT,
    amount      DECIMAL(10,2),
    region      VARCHAR,
    order_date  DATE
)
WITH (
    format       = 'PARQUET',
    partitioning = ARRAY['day(order_date)']
);

-- Проверка
SHOW CREATE TABLE iceberg.demo.orders;
