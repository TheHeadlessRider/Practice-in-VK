-- SoundLake: демонстрационные запросы для скринов в отчёт

-- Топ треков по прослушиваниям
SELECT track_title, artist_name, plays, likes, skips, ROUND(skip_rate, 2) AS skip_rate
FROM iceberg.soundlake.top_tracks_gold
ORDER BY plays DESC;

-- Метрики по артистам за день
SELECT artist_name, metric_date, plays, likes, unique_listeners
FROM iceberg.soundlake.artist_daily_metrics_gold
ORDER BY plays DESC;

-- Проверка слоёв: сколько строк на каждом этапе (Bronze -> Silver -> Gold)
SELECT 'bronze' AS layer, COUNT(*) AS rows FROM iceberg.soundlake.events_bronze
UNION ALL
SELECT 'silver', COUNT(*) FROM iceberg.soundlake.events_silver
UNION ALL
SELECT 'gold_top_tracks', COUNT(*) FROM iceberg.soundlake.top_tracks_gold;
