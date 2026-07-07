-- Загрузка демо-данных в Iceberg-таблицу iceberg.demo.orders

INSERT INTO iceberg.demo.orders (order_id, customer_id, amount, region, order_date) VALUES
    (1, 1, 15000.50, 'Cupertino', DATE '2026-06-01'),
    (2, 2,  8200.00, 'Redmond',   DATE '2026-06-02'),
    (3, 3, 42300.75, 'Seattle',   DATE '2026-06-03'),
    (4, 4,  5600.00, 'Austin',    DATE '2026-06-04'),
    (5, 5, 12750.25, 'Seoul',     DATE '2026-06-05'),
    (6, 1,  9800.00, 'Cupertino', DATE '2026-06-10'),
    (7, 2, 21000.00, 'Redmond',   DATE '2026-06-12');

-- Проверка row count
SELECT count(*) AS row_count FROM iceberg.demo.orders;
