PRAGMA foreign_keys = ON;

DELETE FROM Song_Producer;
DELETE FROM Song;
DELETE FROM Album;
DELETE FROM Producer;
DELETE FROM Music_Artist;

INSERT INTO Music_Artist VALUES
(1, 'SZA', 'R&B'),
(2, 'Olivia Rodrigo', 'Pop Rock'),
(3, 'Frank Ocean', 'Alternative R&B'),
(4, 'Drake', 'Hip-Hop'),
(5, 'Tame Impala', 'Psychedelic Pop'),
(6, 'Lana Del Rey', 'Alternative Pop'),
(7, 'The Weeknd', 'Pop R&B');

INSERT INTO Producer VALUES
(1, 'Carter Lang', 'R&B Production'),
(2, 'Rob Bisel', 'R&B Production'),
(3, 'Dan Nigro', 'Pop Production'),
(4, 'Pharrell Williams', 'Music Production'),
(5, 'Nineteen85', 'Hip-Hop Production'),
(6, 'Kevin Parker', 'Psychedelic Production'),
(7, 'Jack Antonoff', 'Alternative Production'),
(8, 'Max Martin', 'Pop Production');

INSERT INTO Album VALUES
(1, 'SOS', '2022-12-09', 1),
(2, 'SOUR', '2021-05-21', 2),
(3, 'Blonde', '2016-08-20', 3),
(4, 'Views', '2016-04-29', 4),
(5, 'Currents', '2015-07-17', 5),
(6, 'Norman Fucking Rockwell!', '2019-08-30', 6),
(7, 'After Hours', '2020-03-20', 7);

INSERT INTO Song VALUES
(1, 'Kill Bill', '2022-12-09', 1, 1),
(2, 'drivers license', '2021-01-08', 2, 2),
(3, 'Pink + White', '2016-08-20', 3, 3),
(4, 'Hotline Bling', '2015-07-31', 4, 4),
(5, 'The Less I Know the Better', '2015-07-17', 5, 5),
(6, 'Venice Bitch', '2018-09-18', 6, 6),
(7, 'Blinding Lights', '2019-11-29', 7, 7),
(8, 'Good Days', '2020-12-25', 1, 1),
(9, 'good 4 u', '2021-05-14', 2, 2),
(10, 'Can''t Catch Me Now', '2023-11-03', 2, NULL),
(11, 'Patience', '2019-03-22', 5, NULL),
(12, 'Let It Happen', '2015-03-11', 5, 5),
(13, 'Mariners Apartment Complex', '2018-09-12', 6, 6),
(14, 'In Your Eyes', '2020-03-20', 7, 7);

INSERT INTO Song_Producer VALUES
(1, 1, 'Production'),
(1, 2, 'Production'),
(2, 3, 'Production'),
(3, 4, 'Production'),
(4, 5, 'Production'),
(5, 6, 'Production'),
(6, 7, 'Production'),
(7, 8, 'Production'),
(8, 1, 'Production'),
(9, 3, 'Production'),
(10, 3, 'Production'),
(11, 6, 'Production'),
(12, 6, 'Production'),
(13, 7, 'Production'),
(14, 8, 'Production');