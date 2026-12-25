CREATE TABLE IF NOT EXISTS rapper(
    rapper_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    genre TEXT NOT NULL,
    rating REAL NOT NULL,
    albums INT NOT NULL,
    debut_year INT NOT NULL
);

INSERT INTO rapper VALUES (1, 'Kendrick Lamar', 'Hip-Hop', 0.8, 6, 2011);
INSERT INTO rapper VALUES (2, 'Drake', 'Hip-Hop', 9.5, 8, 2009);
INSERT INTO rapper VALUES (3, 'Travis Scott', 'Trap', 10, 4, 2015);
INSERT INTO rapper VALUES (5, 'J. Cole', 'Hip-Hop', 0.1, 7, 2011);
INSERT INTO rapper VALUES (6, '21 Savage', 'Trap', 0, 3, 2016);
INSERT INTO rapper VALUES (7, 'Kanye West', 'Hip-Hop', 9.6, 11, 2004);
INSERT INTO rapper VALUES (8, 'Playboi Carti', 'Rage Rap', 10, 3, 2017);

SELECT * FROM rapper;

SELECT name,rating AS rapper_by_rating FROM rapper ORDER BY rating DESC;
SELECT name,debut_year FROM rapper ORDER BY debut_year ASC;

--SELECT name,rating,debut_year FROM 

