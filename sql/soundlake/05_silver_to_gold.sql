-- SoundLake: Silver -> Gold
-- top_tracks_gold = историческая база (historical_plays_baseline) + сегодняшний прирост (events_silver)
-- artist_daily_metrics_gold — метрика только за сегодняшний батч (как и положено daily-витрине)

INSERT INTO iceberg.soundlake.top_tracks_gold
SELECT
    t.track_id,
    t.track_title,
    a.artist_name,
    b.base_plays + COALESCE(d.plays, 0) AS plays,
    b.base_likes + COALESCE(d.likes, 0) AS likes,
    b.base_skips + COALESCE(d.skips, 0) AS skips,
    CAST(b.base_skips + COALESCE(d.skips, 0) AS DOUBLE)
        / NULLIF(b.base_plays + COALESCE(d.plays, 0), 0) AS skip_rate
FROM iceberg.soundlake.tracks t
JOIN iceberg.soundlake.artists a ON a.artist_id = t.artist_id
JOIN iceberg.soundlake.historical_plays_baseline b ON b.track_id = t.track_id
LEFT JOIN (
    SELECT
        track_id,
        COUNT(*) FILTER (WHERE event_type = 'play') AS plays,
        COUNT(*) FILTER (WHERE event_type = 'like') AS likes,
        COUNT(*) FILTER (WHERE event_type = 'skip') AS skips
    FROM iceberg.soundlake.events_silver
    GROUP BY track_id
) d ON d.track_id = t.track_id;

INSERT INTO iceberg.soundlake.artist_daily_metrics_gold
SELECT
    a.artist_id,
    a.artist_name,
    CAST(s.event_ts AS DATE) AS metric_date,
    COUNT(*) FILTER (WHERE s.event_type = 'play') AS plays,
    COUNT(*) FILTER (WHERE s.event_type = 'like') AS likes,
    COUNT(DISTINCT s.user_id) AS unique_listeners
FROM iceberg.soundlake.events_silver s
JOIN iceberg.soundlake.tracks t  ON t.track_id = s.track_id
JOIN iceberg.soundlake.artists a ON a.artist_id = t.artist_id
GROUP BY a.artist_id, a.artist_name, CAST(s.event_ts AS DATE);
