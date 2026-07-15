-- SoundLake: загрузка батча событий в Bronze
-- Батч соответствует файлу data/events/events_batch_2026-07-15.json
-- (в MVP батч JSON приходит целиком за период и грузится одной операцией,
--  без потокового брокера — см. NFR-7 в требованиях: без Airflow, оркестрация скриптами)

INSERT INTO iceberg.soundlake.events_bronze (event_id, user_id, track_id, event_type, event_ts, city, device, load_batch) VALUES
('e-0001', 'u-771', 1001, 'play', TIMESTAMP '2026-07-15 09:12:03', 'Stockholm', 'mobile', DATE '2026-07-15'),
('e-0002', 'u-771', 1001, 'like', TIMESTAMP '2026-07-15 09:15:40', 'Stockholm', 'mobile', DATE '2026-07-15'),
('e-0003', 'u-204', 1003, 'play', TIMESTAMP '2026-07-15 09:20:11', 'Austin', 'desktop', DATE '2026-07-15'),
('e-0004', 'u-204', 1003, 'skip', TIMESTAMP '2026-07-15 09:20:48', 'Austin', 'desktop', DATE '2026-07-15'),
('e-0005', 'u-559', 1005, 'play', TIMESTAMP '2026-07-15 10:01:22', 'London', 'mobile', DATE '2026-07-15'),
('e-0006', 'u-559', 1005, 'like', TIMESTAMP '2026-07-15 10:04:55', 'London', 'mobile', DATE '2026-07-15'),
('e-0007', 'u-113', 1005, 'play', TIMESTAMP '2026-07-15 10:10:07', 'Manchester', 'mobile', DATE '2026-07-15'),
('e-0008', 'u-113', 1006, 'play', TIMESTAMP '2026-07-15 10:14:29', 'Manchester', 'mobile', DATE '2026-07-15'),
('e-0009', 'u-882', 1007, 'play', TIMESTAMP '2026-07-15 11:02:15', 'Moscow', 'desktop', DATE '2026-07-15'),
('e-0010', 'u-882', 1007, 'like', TIMESTAMP '2026-07-15 11:05:33', 'Moscow', 'desktop', DATE '2026-07-15'),
('e-0011', 'u-882', 1008, 'play', TIMESTAMP '2026-07-15 11:09:02', 'Moscow', 'desktop', DATE '2026-07-15'),
('e-0012', 'u-347', 1009, 'play', TIMESTAMP '2026-07-15 12:30:44', 'Toronto', 'mobile', DATE '2026-07-15'),
('e-0013', 'u-347', 1009, 'skip', TIMESTAMP '2026-07-15 12:31:10', 'Toronto', 'mobile', DATE '2026-07-15'),
('e-0014', 'u-905', 1010, 'play', TIMESTAMP '2026-07-15 13:00:00', 'Vancouver', 'desktop', DATE '2026-07-15'),
('e-0015', 'u-905', 1010, 'like', TIMESTAMP '2026-07-15 13:03:21', 'Vancouver', 'desktop', DATE '2026-07-15'),
('e-0016', 'u-271', 1001, 'play', TIMESTAMP '2026-07-15 14:12:00', 'Gothenburg', 'mobile', DATE '2026-07-15'),
('e-0017', 'u-271', 1002, 'play', TIMESTAMP '2026-07-15 14:16:44', 'Gothenburg', 'mobile', DATE '2026-07-15'),
('e-0018', 'u-408', 1005, 'play', TIMESTAMP '2026-07-15 15:05:18', 'Bristol', 'mobile', DATE '2026-07-15'),
('e-0019', 'u-408', 1005, 'like', TIMESTAMP '2026-07-15 15:07:59', 'Bristol', 'mobile', DATE '2026-07-15'),
('e-0020', 'u-630', 1005, 'play', TIMESTAMP '2026-07-15 16:00:00', 'Leeds', 'desktop', DATE '2026-07-15');
