
-- ITEC 315 Group 8
-- Music Production Database
-- proj_qeu.sql

-- Query 1: List songs by artist
SELECT a.Artist_Name, s.Title
FROM Music_Artist a
JOIN Song s
ON a.Artist_ID = s.Artist_ID
ORDER BY a.Artist_Name;

-- Query 2: Find songs without albums
SELECT Title, ReleaseDate
FROM Song
WHERE Album_ID IS NULL;

-- Query 3: Find producers for each song
SELECT s.Title, p.Producer_Name, sp.Role
FROM Song s
JOIN Song_Producer sp
ON s.Song_ID = sp.SongID
JOIN Producer p
ON sp.ProducerID = p.ProducerID
ORDER BY s.Title;

-- Query 4: Count songs per artist
SELECT a.Artist_Name,
COUNT(s.Song_ID) AS TotalSongs
FROM Music_Artist a
LEFT JOIN Song s
ON a.Artist_ID = s.Artist_ID
GROUP BY a.Artist_ID, a.Artist_Name;

-- Query 5: Producers with multiple songs
SELECT p.Producer_Name,
COUNT(sp.SongID) AS TotalSongs
FROM Producer p
JOIN Song_Producer sp
ON p.ProducerID = sp.ProducerID
GROUP BY p.ProducerID, p.Producer_Name
HAVING COUNT(sp.SongID) > 1;

-- Query 6: Combine artists and producers
SELECT Artist_Name AS Name,
'Artist' AS Position
FROM Music_Artist
UNION
SELECT Producer_Name AS Name,
'Producer' AS Position
FROM Producer;

-- Query 7: Artists with both types of releases
SELECT a.Artist_Name
FROM Music_Artist a
JOIN Song s
ON a.Artist_ID = s.Artist_ID
WHERE s.Album_ID IS NULL
INTERSECT
SELECT a.Artist_Name
FROM Music_Artist a
JOIN Song s
ON a.Artist_ID = s.Artist_ID
WHERE s.Album_ID IS NOT NULL;

-- Query 8: Count songs per album
SELECT a.AlbumTitle,
COUNT(s.Song_ID) AS TotalSongs
FROM Album a
LEFT JOIN Song s
ON a.Album_ID = s.Album_ID
GROUP BY a.Album_ID, a.AlbumTitle;

-- Query 9: Songs with multiple producers
SELECT s.Title,
COUNT(sp.ProducerID) AS TotalProducers
FROM Song s
JOIN Song_Producer sp
ON s.Song_ID = sp.SongID
GROUP BY s.Song_ID, s.Title
HAVING COUNT(sp.ProducerID) > 1;

-- Query 10: Five most recent releases
SELECT Title, ReleaseDate
FROM Song
ORDER BY ReleaseDate DESC
LIMIT 5;

-- View 1: Song details
CREATE VIEW IF NOT EXISTS Song_Details AS
SELECT s.Song_ID,
s.Title,
a.Artist_Name,
COALESCE(al.AlbumTitle, 'No Album') AS Album,
s.ReleaseDate
FROM Song s
JOIN Music_Artist a
ON s.Artist_ID = a.Artist_ID
LEFT JOIN Album al
ON s.Album_ID = al.Album_ID;

-- Display View 1
SELECT * FROM Song_Details;

-- View 2: Producer credits
CREATE VIEW IF NOT EXISTS Producer_Credits AS
SELECT s.Title,
p.Producer_Name,
sp.Role
FROM Song s
JOIN Song_Producer sp
ON s.Song_ID = sp.SongID
JOIN Producer p
ON sp.ProducerID = p.ProducerID;

-- Display View 2
SELECT * FROM Producer_Credits;
