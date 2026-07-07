-- Демонстрационная OLTP-таблица в PostgreSQL для проверки федеративного JOIN
-- (Iceberg-таблица в S3/MinIO JOIN с обычной таблицей в PostgreSQL через Trino)

CREATE TABLE IF NOT EXISTS customers (
    customer_id   BIGINT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    region        VARCHAR(50)
);

INSERT INTO customers (customer_id, customer_name, region) VALUES
    (1, 'Apple Inc.', 'Cupertino'),
    (2, 'Microsoft Corporation', 'Redmond'),
    (3, 'Amazon.com Inc.', 'Seattle'),
    (4, 'Tesla Inc.', 'Austin'),
    (5, 'Samsung Electronics', 'Seoul')
ON CONFLICT (customer_id) DO NOTHING;
