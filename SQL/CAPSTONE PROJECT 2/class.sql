CREATE TABLE IF NOT EXISTS Resta(
    name TEXT NOT NULL,
    neighbourhood TEXT NOT NULL,
    cuisine TEXT NOT NULL,
    ratings INT NOT NULL,
    price TEXT NOT NULL,
    health TEXT NOT NULL
);


INSERT INTO Resta(name, neighbourhood, cuisine, ratings, price, health) VALUES

('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', ''),
('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ''),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

SELECT * FROM Resta;

SELECT * FROM Resta ORDER BY name ASC;
SELECT * FROM Resta ORDER BY name DESC;
SELECT * FROM Resta ORDER BY ratings DESC;
SELECT * FROM Resta ORDER BY ratings ASC;
SELECT * FROM Resta ORDER BY LENGTH(price) ASC;
SELECT * FROM Resta ORDER BY neighbourhood ASC;
SELECT * FROM Resta ORDER BY cuisine ASC, ratings DESC;

SELECT * FROM Resta WHERE neighbourhood = 'Brooklyn';
SELECT * FROM Resta WHERE cuisine = 'Pizza';
SELECT * FROM Resta WHERE ratings > 4.0;
SELECT * FROM Resta WHERE ratings < 4.0;
SELECT * FROM Resta WHERE health = 'A';

SELECT * FROM Resta
WHERE neighbourhood = 'Brooklyn' AND ratings > 4.0;

SELECT * FROM Resta
WHERE cuisine = 'Pizza' OR cuisine = 'Italian';

SELECT * FROM Resta
WHERE NOT neighbourhood = 'Midtown';

SELECT * FROM Resta
WHERE health = 'A' AND ratings > 4.0;

SELECT * FROM Resta
WHERE (neighbourhood = 'Brooklyn' OR neighbourhood = 'Queens')
AND health = 'A';

SELECT * FROM Resta
WHERE ratings BETWEEN 3.5 AND 4.5;

SELECT * FROM Resta
WHERE neighbourhood IN ('Brooklyn', 'Queens', 'Midtown');

SELECT * FROM Resta
WHERE cuisine NOT IN ('Chinese');

SELECT * FROM Resta
WHERE name LIKE 'D%';

SELECT * FROM Resta
WHERE name LIKE '%Pizza';

SELECT * FROM Resta
WHERE name LIKE '%a%';

SELECT * FROM Resta
WHERE health = '';

SELECT * FROM Resta
WHERE health IS NULL;

SELECT * FROM Resta
WHERE health != '';

SELECT * FROM Resta
WHERE health = '' OR health IS NULL;

SELECT * FROM Resta
WHERE neighbourhood = 'Brooklyn'
ORDER BY ratings DESC;

SELECT * FROM Resta
WHERE cuisine = 'Pizza'
AND price IN ('$', '$$');

SELECT * FROM Resta
WHERE ratings > 3.5
AND cuisine != 'Chinese'
ORDER BY ratings DESC;

SELECT * FROM Resta
WHERE health = 'A'
ORDER BY name ASC;

SELECT * FROM Resta
ORDER BY ratings DESC
LIMIT 3;

SELECT * FROM Resta
ORDER BY LENGTH(price) ASC
LIMIT 2;

SELECT * FROM Resta
WHERE cuisine = 'Italian' AND ratings >= 4.0
ORDER BY ratings DESC;

SELECT * FROM Resta
WHERE ratings BETWEEN 3.0 AND 4.0
ORDER BY ratings DESC;

SELECT * FROM Resta
WHERE neighbourhood IN ('Brooklyn', 'Queens')
ORDER BY name ASC;

SELECT * FROM Resta
WHERE health IN ('A', 'B');

SELECT * FROM Resta
WHERE price IN ('$', '$$')
ORDER BY ratings DESC;

SELECT * FROM Resta
WHERE name LIKE '%o%' AND ratings > 3.5
ORDER BY ratings DESC;

SELECT * FROM Resta
WHERE neighbourhood = 'Brooklyn'
ORDER BY ratings DESC
LIMIT 1;

SELECT * FROM Resta
WHERE health != '' AND health IS NOT NULL;