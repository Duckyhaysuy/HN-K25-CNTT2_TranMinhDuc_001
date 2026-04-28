-- Phần 1:

CREATE DATABASE GAME_SYSTEM;
USE GAME_SYSTEM;

CREATE TABLE Games(
	game_id VARCHAR(5) PRIMARY KEY NOT NULL,
    game_name VARCHAR(100) UNIQUE NOT NULL,
    genre VARCHAR(50) NOT NULL,
    developer VARCHAR(50) NOT NULL
);

CREATE TABLE Matches(
	match_id VARCHAR(5) PRIMARY KEY NOT NULL,
    game_id VARCHAR(5) NOT NULL,
    arena_name VARCHAR(50) NOT NULL,
    start_time DATETIME NOT NULL,
    entry_fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

CREATE TABLE Players(
	player_id VARCHAR(5) PRIMARY KEY NOT NULL,
    nickname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    rank_level VARCHAR(50) NOT NULL
);

CREATE TABLE Registrations(
	reg_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    match_id VARCHAR(5) NOT NULL,
    player_id VARCHAR(5) NOT NULL,
    team_name VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

INSERT INTO Games VALUES
('G01', 'League of Legends', 'MOBA', 'Riot'),
('G02', 'Valorant', 'FPS', 'Riot'),
('G03', 'DOTA 2', 'MOBA', 'Valve'),
('G04', 'CS2', 'FPS', 'Valve');

INSERT INTO Matches VALUES
('S01', 'G01', 'Stadium A', '2025-11-10 18:00:00', 500000.00),
('S02', 'G02', 'Studio B', '2025-11-10 20:00:00', 300000.00),
('S03', 'G01', 'Stadium A', '2025-11-11 09:00:00', 200000.00),
('S04', 'G04', 'Online Server', '2025-11-11 14:00:00', 150000.00);

INSERT INTO Players VALUES
('P01', 'Faker', 'faker@t1.com', 'Challenger'),
('P02', 'Tenz', 'tenz@sentinels.com', 'Radiant'),
('P03', 'S1mple', 'simple@navi.com', 'Global Elite');

INSERT INTO Registrations(match_id, player_id, team_name, status) VALUES
('S01', 'P01', 'T1', 'Confirmed'),
('S02', 'P02', 'Sentinels', 'Confirmed'),
('S01', 'P03', 'NAVI', 'Canceled'),
('S04', 'P01', 'T1', 'Confirmed'),
('S03', 'P02', 'MixTeam', 'Pending');

UPDATE Matches
SET entry_fee = entry_fee * 1.15
WHERE match_id = 'S01';

UPDATE Players
SET rank_level = 'Legendary'
WHERE nickname = 'Faker';

DELETE FROM Registrations WHERE status = 'Canceled';
SELECT * FROM Registrations;

ALTER TABLE Matches ADD CONSTRAINT chk_entry_fee CHECK(entry_fee >= 0);

ALTER TABLE Registrations ALTER COLUMN status SET DEFAULT 'Pending';

ALTER TABLE Players ADD COLUMN nationlity VARCHAR(50) AFTER rank_level;


-- Phần 2:

SELECT * FROM Games
WHERE genre = 'Moba';

SELECT nickname, email
FROM Players
WHERE nickname LIKE '%e%';

SELECT match_id, arena_name, start_time
FROM Matches
ORDER BY start_time DESC;

SELECT * FROM Matches
ORDER BY entry_fee ASC
LIMIT 3;

SELECT game_name, genre
FROM Games
LIMIT 2 OFFSET 1;

UPDATE Matches
SET entry_fee = entry_fee * 0.8
WHERE arena_name = 'Online Server';
SELECT * FROM Matches;

UPDATE Players
SET nickname = UPPER(nickname);
SELECT * FROM Players;

DELETE FROM Registrations 
WHERE match_id IN (
	SELECT match_id
    FROM Matches
    WHERE entry_fee = 0);
DELETE FROM Matches
WHERE entry_fee = 0;


-- Phần 3:
SELECT r.reg_id, p.nickname, g.game_name, r.team_name
FROM Registrations r
JOIN Players p ON r.player_id = p.player_id
JOIN Matches m ON r.match_id = m.match_id
JOIN Games g ON m.game_id = g.game_id
WHERE r.status = 'Confirmed';

SELECT g.game_name, m.start_time
FROM Games g
LEFT JOIN Matches m ON g.game_id = m.game_id;

SELECT status, COUNT(*) AS Tong_don_dang_ky
FROM Registrations
GROUP BY status;

SELECT p.nickname, COUNT(r.match_id) AS Tong_tran
FROM Players p 
JOIN Registrations r ON p.player_id = r.player_id
GROUP BY p.player_id, p.nickname
HAVING COUNT(r.match_id) >= 2;

SELECT * FROM Matches
WHERE entry_fee < (SELECT AVG(entry_fee) FROM Matches);

SELECT * FROM Matches
WHERE start_time BETWEEN '2025-11-01 00:00:00' AND '2025-11-30 23:59:59';

SELECT p.nickname, p.email ,p.rank_level
FROM Players p
JOIN Registrations r ON r.player_id = p.player_id
JOIN Matches m ON m.match_id = r.match_id
JOIN Games g ON g.game_id = m.game_id
WHERE g.game_name = 'League of Legends';