-- SoundLake: создание Iceberg-таблиц ядра платформы (схема soundlake)
-- Слои: reference-данные (artists/releases/tracks), Bronze/Silver события, Gold-витрины

CREATE SCHEMA IF NOT EXISTS iceberg.soundlake;

-- Артисты
CREATE TABLE IF NOT EXISTS iceberg.soundlake.artists (
    artist_id     BIGINT,
    artist_name   VARCHAR,
    country       VARCHAR,
    genre         VARCHAR
) WITH (format = 'PARQUET');

-- Релизы (альбомы/синглы)
CREATE TABLE IF NOT EXISTS iceberg.soundlake.releases (
    release_id     BIGINT,
    artist_id      BIGINT,
    release_title  VARCHAR,
    release_type   VARCHAR,   -- album / single / ep
    release_date   DATE
) WITH (format = 'PARQUET');

-- Треки: метаданные + путь к файлу в MinIO
CREATE TABLE IF NOT EXISTS iceberg.soundlake.tracks (
    track_id       BIGINT,
    release_id     BIGINT,
    artist_id      BIGINT,
    track_title    VARCHAR,
    duration_sec   INTEGER,
    file_format    VARCHAR,
    storage_path   VARCHAR    -- s3a://media/originals/...
) WITH (format = 'PARQUET');

-- Bronze: события прослушиваний как есть, без очистки (сырые батчи)
CREATE TABLE IF NOT EXISTS iceberg.soundlake.events_bronze (
    event_id     VARCHAR,
    user_id      VARCHAR,
    track_id     BIGINT,
    event_type   VARCHAR,   -- play / skip / like / save
    event_ts     TIMESTAMP,
    city         VARCHAR,
    device       VARCHAR,
    load_batch   DATE
) WITH (
    format = 'PARQUET',
    partitioning = ARRAY['day(event_ts)']
);

-- Silver: очищенные события (валидные track_id, без дублей, приведённые типы)
CREATE TABLE IF NOT EXISTS iceberg.soundlake.events_silver (
    event_id     VARCHAR,
    user_id      VARCHAR,
    track_id     BIGINT,
    event_type   VARCHAR,
    event_ts     TIMESTAMP,
    city         VARCHAR,
    device        VARCHAR
) WITH (
    format = 'PARQUET',
    partitioning = ARRAY['day(event_ts)']
);

-- Gold: витрина по трекам
CREATE TABLE IF NOT EXISTS iceberg.soundlake.top_tracks_gold (
    track_id       BIGINT,
    track_title    VARCHAR,
    artist_name    VARCHAR,
    plays          BIGINT,
    likes          BIGINT,
    skips          BIGINT,
    skip_rate      DOUBLE
) WITH (format = 'PARQUET');

-- Gold: витрина по артистам в разрезе дня
CREATE TABLE IF NOT EXISTS iceberg.soundlake.artist_daily_metrics_gold (
    artist_id      BIGINT,
    artist_name    VARCHAR,
    metric_date    DATE,
    plays          BIGINT,
    likes          BIGINT,
    unique_listeners BIGINT
) WITH (format = 'PARQUET');
