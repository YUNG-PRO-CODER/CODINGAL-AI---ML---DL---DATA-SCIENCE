DROP TABLE IF EXISTS custombers;

CREATE TABLE IF NOT EXISTS custombers (
    cusID INT,
    name VARCHAR(255),
    age INT,
    weight INT,
    height INT,
    address VARCHAR(255),
    prod_num VARCHAR(255)
);


INSERT INTO custombers
(cusID, name, age, weight, height, address, prod_num)
VALUES
(900, 'Lil Uzi', 24, 68, 163, 'Los Angeles', '68646383'),
(800, 'NBA YoungBoy', 25, 75, 173, 'New York', '943223452'),
(700, 'Travis Scott', 32, 75, 178, 'Houston', '82736491'),
(850, 'Playboi Carti', 29, 75, 178, 'Atlanta', '91827364'),
(900, 'Lil Uzi', 24, 68, 163, 'Los Angeles', '68646383'),
(800, 'NBA YoungBoy', 25, 75, 173, 'New York', '943223452'),
(850, 'Playboi Carti', 29, 75, 178, 'Atlanta', '91827364'),
(950, 'Drake', 39, 85, 183, 'Toronto', '73648291'),
(950, 'Drake', 39, 85, 183, 'Toronto', '73648291'),
(700, 'Travis Scott', 32, 75, 178, 'Houston', '82736491'),
(950, 'Drake', 39, 85, 183, 'Toronto', '73648291'),
(750, 'Kendrick Lamar', 38, 66, 168, 'Compton', '62819374'),
(650, 'Central Cee', 27, 75, 180, 'London', '83726194');


SELECT * FROM custombers;

SELECT * FROM custombers
WHERE age >= 20 OR name LIKE '%D';

SELECT * FROM custombers
WHERE cusID > 800 AND name LIKE 'P%';

SELECT * FROM custombers
WHERE cusID = (
    SELECT MIN(cusID) FROM custombers
);

SELECT * FROM custombers
WHERE CAST(prod_num AS INTEGER) = (
    SELECT MAX(CAST(prod_num AS INTEGER))
    FROM custombers
);

SELECT name, age, cusID, prod_num
FROM custombers
WHERE CAST(prod_num AS INTEGER) = (
    SELECT MAX(CAST(prod_num AS INTEGER))
    FROM custombers
);

DELETE FROM custombers
WHERE name = 'Central Cee';

SELECT COUNT(name) AS total_names
FROM custombers;

SELECT COUNT(*) AS total_records
FROM custombers;

SELECT COUNT(DISTINCT name) AS unique_rappers
FROM custombers;

SELECT COUNT(DISTINCT cusID) AS unique_customer_ids
FROM custombers;

SELECT COUNT(*) AS people_over_35
FROM custombers
WHERE age > 35;

SELECT COUNT(DISTINCT age) AS unique_ages_over_35
FROM custombers
WHERE age > 35;

SELECT DISTINCT address
FROM custombers;

SELECT DISTINCT name
FROM custombers;

SELECT AVG(weight) AS average_weight
FROM custombers;

SELECT AVG(height) AS average_height
FROM custombers;

SELECT MAX(weight) AS highest_weight
FROM custombers;

SELECT MIN(weight) AS lowest_weight
FROM custombers;

SELECT MAX(height) AS highest_height
FROM custombers;

SELECT MIN(height) AS lowest_height
FROM custombers;

SELECT * FROM custombers
ORDER BY age ASC;

SELECT * FROM custombers
ORDER BY height DESC;

SELECT * FROM custombers
ORDER BY weight DESC;

SELECT * FROM custombers
LIMIT 5;

SELECT * FROM custombers
LIMIT 5 OFFSET 5;

UPDATE custombers
SET age = 39
WHERE name = 'Kendrick Lamar';

SELECT age, COUNT(*) AS total
FROM custombers
GROUP BY age
ORDER BY age;

SELECT age, AVG(weight) AS average_weight
FROM custombers
GROUP BY age;


SELECT age, COUNT(*) AS total
FROM custombers
GROUP BY age
HAVING COUNT(*) > 1;


SELECT * FROM custombers;
