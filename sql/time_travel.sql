-- Time Travel в Trino/Iceberg.
-- ВАЖНО: реальный синтаксис Trino — FOR TIMESTAMP AS OF / FOR VERSION AS OF
-- (в презентации курса упоминался "FOR SYSTEM_TIME AS OF" — это синтаксис ANSI SQL/SQL Server,
--  в Trino нужно использовать именно FOR TIMESTAMP AS OF, иначе будет synax error)

-- 1. Смотрим историю снапшотов таблицы — понадобятся committed_at и snapshot_id
SELECT snapshot_id, committed_at, operation
FROM iceberg.demo."orders$snapshots"
ORDER BY committed_at;

-- 2. Time travel по времени — подставьте timestamp из committed_at выше
-- SELECT * FROM iceberg.demo.orders FOR TIMESTAMP AS OF TIMESTAMP '2026-06-05 12:00:00.000 UTC';

-- 3. Time travel по номеру снапшота — подставьте snapshot_id из шага 1
-- SELECT * FROM iceberg.demo.orders FOR VERSION AS OF 1234567890123456789;

-- 4. Сравнение снапшотов (например, до и после очередного INSERT)
-- SELECT count(*) FROM iceberg.demo.orders FOR VERSION AS OF <snapshot_id_1>;
-- SELECT count(*) FROM iceberg.demo.orders FOR VERSION AS OF <snapshot_id_2>;
