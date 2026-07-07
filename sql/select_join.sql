-- Федеративный запрос: Iceberg-таблица (S3/Parquet) JOIN с таблицей в PostgreSQL
-- Источник 1: iceberg.demo.orders   (каталог iceberg -> MinIO)
-- Источник 2: postgres.public.customers (каталог postgres -> тот же контейнер postgres, база iceberg_catalog)

SELECT
    o.order_id,
    o.order_date,
    o.amount,
    c.customer_name,
    c.region
FROM iceberg.demo.orders o
JOIN postgres.public.customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date;

-- Дополнительно: агрегация по регионам (аналитический запрос поверх Iceberg)
SELECT
    region,
    count(*)        AS orders_count,
    sum(amount)      AS total_amount
FROM iceberg.demo.orders
GROUP BY region
ORDER BY total_amount DESC;
