-- SoundLake: наполнение справочников (артисты, релизы, треки)

INSERT INTO iceberg.soundlake.artists (artist_id, artist_name, country, genre) VALUES
(1, 'Coldplay', 'UK', 'rock'),
(2, 'Queen', 'UK', 'rock'),
(3, 'Muse', 'UK', 'rock'),
(4, 'Lena Orlova', 'Russia', 'pop'),
(5, 'The Paper Crowns', 'Canada', 'alternative');

INSERT INTO iceberg.soundlake.releases (release_id, artist_id, release_title, release_type, release_date) VALUES
(101, 1, 'Viva la Vida or Death and All His Friends', 'album', DATE '2025-03-14'),
(102, 2, 'Sheer Heart Attack', 'album', DATE '2025-06-02'),
(103, 3, 'Origin of Symmetry', 'album', DATE '2025-09-21'),
(104, 4, 'Свет и тень', 'album', DATE '2026-01-10'),
(105, 5, 'Static Bloom', 'single', DATE '2026-04-05');

INSERT INTO iceberg.soundlake.tracks (track_id, release_id, artist_id, track_title, duration_sec, file_format, storage_path) VALUES
(1001, 101, 1, 'Viva La Vida', 242, 'FLAC', 's3a://media/originals/coldplay_viva_la_vida.flac'),
(1002, 101, 1, 'Afterglow', 198, 'FLAC', 's3a://media/originals/1002.flac'),
(1003, 102, 2, 'Killer Queen', 181, 'WAV', 's3a://media/originals/queen_killer_queen.wav'),
(1004, 102, 2, 'Low Tide', 205, 'WAV', 's3a://media/originals/1004.wav'),
(1005, 103, 3, 'Feeling Good', 174, 'MP3', 's3a://media/originals/muse_feeling_good.mp3'),
(1006, 103, 3, 'Night Signal', 176, 'MP3', 's3a://media/originals/1006.mp3'),
(1007, 104, 4, 'Свет и тень', 220, 'FLAC', 's3a://media/originals/1007.flac'),
(1008, 104, 4, 'Отражение', 201, 'FLAC', 's3a://media/originals/1008.flac'),
(1009, 105, 5, 'Static Bloom', 243, 'WAV', 's3a://media/originals/1009.wav'),
(1010, 103, 3, 'Afterparty', 167, 'MP3', 's3a://media/originals/1010.mp3');
