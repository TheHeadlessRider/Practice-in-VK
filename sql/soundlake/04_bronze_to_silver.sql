-- SoundLake: Bronze -> Silver
-- Очистка: убираем дубли event_id, оставляем только события с валидным track_id
-- (ELT: трансформация делается SQL-ом внутри Trino, без Spark — см. слайд "ETL vs ELT")

INSERT INTO iceberg.soundlake.events_silver
SELECT
    b.event_id,
    b.user_id,
    b.track_id,
    b.event_type,
    b.event_ts,
    b.city,
    b.device
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY event_ts) AS rn
    FROM iceberg.soundlake.events_bronze
) b
JOIN iceberg.soundlake.tracks t ON t.track_id = b.track_id
WHERE b.rn = 1;
