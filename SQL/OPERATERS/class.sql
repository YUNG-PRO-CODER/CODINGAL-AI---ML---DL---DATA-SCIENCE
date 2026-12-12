CREATE IF NOT EXISTS TABLE custombers(
    cusID int,
    name varchar(255),
    age int,
    address varchar(255),
    prod_num varchar(255)
);

INSERT INTO custombers(cusID, name, age, address, prod_num) VALUES

(900, 'Lil Uzi', 24, '1427 Sunset Boulevard, Los Angeles', 68646383),
(800, 'NBA YoungBoy', 25, '88 Raymond Avenue, New York', 943223452),
(700, 'Travis Scott', 32, '56 Oakwood Street, Houston', 82736491),
(850, 'Playboi Carti', 29, '214 Maple Drive, Atlanta', 91827364),
(950, 'Drake', 39, '73 King Street, Toronto', 73648291),
(750, 'Kendrick Lamar', 38, '19 Palm Avenue, Compton', 62819374),
(650, 'Central Cee', 27, '42 Willow Road, London', 83726194);

SELECT * FROM custombers;

SELECT * FROM custombers WHERE age >= 20 or name LIKE "%D";

SELECT * FROM custombers WHERE cusID > 800 and name LIKE "P%";

SELECT * FROM custombers WHERE cusID = (SELECT MIN(cusID) FROM custombers);

SELECT * FROM custombers WHERE prod_num = (SELECT MAX(prod_num) FROM custombers);

SELECT name, age, cusID, prod_num FROM custombers WHERE prod_num = (SELECT MAX(prod_num) FROM custombers);

DELETE FROM custombers WHERE name LIKE "%Central Cee%";

SELECT * FROM custombers