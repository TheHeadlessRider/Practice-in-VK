-- SoundLake: добавление ещё двух артистов и их треков (доп. каталог)

INSERT INTO iceberg.soundlake.artists (artist_id, artist_name, country, genre) VALUES
(6, 'Red Hot Chili Peppers', 'USA', 'funk rock'),
(7, 'King Crimson', 'UK', 'progressive rock');

INSERT INTO iceberg.soundlake.releases (release_id, artist_id, release_title, release_type, release_date) VALUES
(106, 6, 'Californication', 'album', DATE '2025-05-08'),
(107, 7, 'In the Court of the Crimson King', 'album', DATE '2025-11-19');

INSERT INTO iceberg.soundlake.tracks (track_id, release_id, artist_id, track_title, duration_sec, file_format, storage_path) VALUES
(1011, 106, 6, 'Californication', 322, 'FLAC', 's3a://media/originals/rhcp_californication.flac'),
(1012, 106, 6, 'Can''t Stop', 269, 'WAV', 's3a://media/originals/rhcp_cant_stop.wav'),
(1013, 107, 7, '21st Century Schizoid Man', 445, 'FLAC', 's3a://media/originals/king_crimson_21st_century_schizoid_man.flac');
