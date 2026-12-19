CREATE TABLE IF NOT EXISTS book(
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT NOT NULL,
    rating REAL NOT NULL,
    pages INT NOT NULL,
    publish_year INT NOT NULL
);

INSERT INTO book VALUES (1, 'Dragon Quest', 'Fantasy', 9.2, 312, 2021);
INSERT INTO book VALUES (2, 'Code Wizards', 'Sci-Fi', 8.5, 280, 2020);
INSERT INTO book VALUES (3, 'Ocean Deep', 'Adventure', 7.8, 195, 2022);
INSERT INTO book VALUES (4, 'Star Rangers', 'Sci-Fi', 9.5, 340, 2019);
INSERT INTO book VALUES (5, 'Forest Secrets', 'Fantasy', 8.1, 228, 2023);
INSERT INTO book VALUES (6, 'Robot City', 'Sci-Fi', 7.2, 260, 2021);
INSERT INTO book VALUES (7, 'Time Jumpers', 'Adventure', 8.9, 175, 2022);
INSERT INTO book VALUES (8, 'Magic Academy', 'Fantasy', 9.0, 398, 2020);

SELECT * FROM book;
 
SELECT * FROM book ORDER BY rating DESC;

SELECT * FROM book ORDER BY book_id ASC;

SELECT * FROM book ORDER BY genre ASC;


SELECT * FROM book ORDER BY rating DESC LIMIT 3;

SELECT * FROM book ORDER BY book_id ASC LIMIT 5;

SELECT * FROM book ORDER BY genre ASC LIMIT 6;

SELECT * FROM book GROUP by genre;

SELECT genre, COUNT(*) AS genre_top FROM book GROUP BY genre and average rating per genre

SELECT genre, SUM(pages) AS total_pages, AVG(rating) AS avg_rating
FROM book
GROUP BY genre;

SELECT genre, COUNT(*) AS BOOK_COUNT FROM book GROUP BY genre HAVING COUNT(*) > 2;

SELECT genre, AVG(rating) AS avg_rating FROM book GROUP BY genre HAVING AVG(rating) >= 8.5;

