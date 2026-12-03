PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE Music_Artist (
  Artist_ID INT PRIMARY KEY NOT NULL CHECK(typeof(Artist_ID)='integer'),
  Artist_Name VARCHAR(100),
  Genre VARCHAR(50)
);
CREATE TABLE Producer (
  ProducerID INT PRIMARY KEY NOT NULL CHECK(typeof(ProducerID)='integer'),
  Producer_Name VARCHAR(100),
  Specialty VARCHAR(100)
);
CREATE TABLE Album (
  Album_ID INT PRIMARY KEY NOT NULL CHECK(typeof(Album_ID)='integer'),
  AlbumTitle VARCHAR(150) NOT NULL,
  ReleaseDate DATE CHECK(ReleaseDate IS NULL OR
    (length(ReleaseDate)=10 AND date(ReleaseDate,'+0 days') IS ReleaseDate)),
  Artist_ID INT NOT NULL REFERENCES Music_Artist(Artist_ID)
);
CREATE TABLE Song (
  Song_ID INT PRIMARY KEY NOT NULL CHECK(typeof(Song_ID)='integer'),
  Title VARCHAR(150) NOT NULL,
  ReleaseDate DATE CHECK(ReleaseDate IS NULL OR
    (length(ReleaseDate)=10 AND date(ReleaseDate,'+0 days') IS ReleaseDate)),
  Artist_ID INT NOT NULL REFERENCES Music_Artist(Artist_ID),
  Album_ID INT REFERENCES Album(Album_ID)
);
CREATE TABLE Song_Producer (
  SongID INT NOT NULL REFERENCES Song(Song_ID),
  ProducerID INT NOT NULL REFERENCES Producer(ProducerID),
  Role VARCHAR(100),
  PRIMARY KEY (SongID, ProducerID)
);

INSERT INTO Music_Artist VALUES
  (9, 'Billie Eilish', 'Pop'),
  (11, 'Coldplay', 'Alternative rock'),
  (29, 'Michael Jackson', 'Pop'),
  (43, 'Temper City', 'Alternative rock');

INSERT INTO Producer VALUES
  (9, 'Aviv Barenholtz', 'Record production'),
  (15, 'Chen Kordova', 'Record production'),
  (17, 'Coldplay', 'Record production'),
  (30, 'FINNEAS', 'Record production'),
  (54, 'Ken Nelson', 'Record production'),
  (65, 'Michael Jackson', 'Record production'),
  (80, 'Quincy Jones', 'Record production');

INSERT INTO Album VALUES
  (7, 'HIT ME HARD AND SOFT', '2024-05-17', 9),
  (10, 'Parachutes', '2000-07-10', 11),
  (22, 'Thriller', '1982-11-30', 29);

INSERT INTO Song VALUES
  (12, 'Billie Jean', '1982-11-30', 29, 22),
  (28, 'BIRDS OF A FEATHER', '2024-05-17', 9, 7),
  (34, 'Beat It', '1982-11-30', 29, 22),
  (35, 'Self Aware', '2026-02-15', 43, NULL),
  (48, 'Yellow', '2000-07-10', 11, 10);

INSERT INTO Song_Producer VALUES
  (12, 80, 'Producer'),
  (12, 65, 'Co-producer'),
  (28, 30, 'Producer'),
  (34, 80, 'Producer'),
  (34, 65, 'Co-producer'),
  (35, 15, 'Producer'),
  (35, 9, 'Producer'),
  (48, 17, 'Producer'),
  (48, 54, 'Producer');
COMMIT;
