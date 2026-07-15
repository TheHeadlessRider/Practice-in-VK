-- SoundLake: историческая база прослушиваний (накопленные плеи ДО текущего batch-события)
-- Имитирует реальную платформу: у треков уже есть накопленная история,
-- а events_bronze/events_silver — это только сегодняшний батч новых событий.
-- top_tracks_gold = historical_plays_baseline + сегодняшний прирост из events_silver.

CREATE TABLE IF NOT EXISTS iceberg.soundlake.historical_plays_baseline (
    track_id    BIGINT,
    base_plays  BIGINT,
    base_likes  BIGINT,
    base_skips  BIGINT
) WITH (format = 'PARQUET');

INSERT INTO iceberg.soundlake.historical_plays_baseline (track_id, base_plays, base_likes, base_skips) VALUES
(1001, 42300000, 1850000, 620000),   -- Viva La Vida — Coldplay
(1002, 210000,   8500,    15000),
(1003, 38750000, 1620000, 540000),   -- Killer Queen — Queen
(1004, 180000,   6200,    12000),
(1005, 51200000, 2340000, 710000),   -- Feeling Good — Muse
(1006, 260000,   9800,    18000),
(1007, 890000,   42000,   31000),
(1008, 640000,   28000,   22000),
(1009, 310000,   14500,   26000),
(1010, 175000,   6900,    11000),
(1011, 68500000, 3120000, 890000),   -- Californication — Red Hot Chili Peppers
(1012, 45900000, 2010000, 610000),   -- Can't Stop — Red Hot Chili Peppers
(1013, 22400000, 980000,  410000);   -- 21st Century Schizoid Man — King Crimson
