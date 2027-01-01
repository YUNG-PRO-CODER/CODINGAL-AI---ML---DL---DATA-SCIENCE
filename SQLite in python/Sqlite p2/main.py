import sqlite3
import pandas as pd

conn = sqlite3.connect('movies.db')
cursor = conn.cursor()

cursor.executescript("""
DROP TABLE IF EXISTS Movie;
DROP TABLE IF EXISTS Actor;
DROP TABLE IF EXISTS Movie_Actor;

CREATE TABLE Movie (
    Movie_Id INTEGER PRIMARY KEY,
    Title TEXT,
    Genre TEXT,
    Year INTEGER,
    Rating REAL,
    Duration INTEGER
);

CREATE TABLE Actor (
    Actor_Id INTEGER PRIMARY KEY,
    Actor_Name TEXT,
    Birth_Year INTEGER,
    Country TEXT
);

CREATE TABLE Movie_Actor (
    Movie_Id INTEGER,
    Actor_Id INTEGER
);

INSERT INTO Movie VALUES
(1,'The Lion King','Animation',1994,8.5,88),
(2,'Toy Story','Animation',1995,8.3,81),
(3,'Frozen','Animation',2013,7.4,102),
(4,'Moana','Animation',2016,7.6,107),
(5,'Spider-Man','Action',2002,7.3,121),
(6,'Black Panther','Action',2018,7.3,134),
(7,'Avengers','Action',2012,8.0,143),
(8,'Matilda','Drama',1996,7.0,98),
(9,'Home Alone','Comedy',1990,7.7,103),
(10,'Elf','Comedy',2003,6.9,97),
(11,'Coco','Animation',2017,8.4,105),
(12,'Interstellar','Drama',2014,8.6,169);

INSERT INTO Actor VALUES
(1,'Tom Hanks',1956,'USA'),
(2,'Idris Elba',1972,'UK'),
(3,'Chadwick Boseman',1976,'USA'),
(4,'Scarlett Johansson',1984,'USA'),
(5,'Macaulay Culkin',1980,'USA'),
(6,'Will Smith',1968,'USA'),
(7,'Meryl Streep',1949,'USA'),
(8,'Lupita Nyongo',1983,'Kenya'),
(9,'Priyanka Chopra',1982,'India'),
(10,'Jackie Chan',1954,'China');

INSERT INTO Movie_Actor VALUES
(1,2),(2,1),(5,1),(6,3),(6,8),
(7,4),(8,7),(9,5),(11,2),(12,1);
""")

conn.commit()
print("Database ready!")

print("\n--- MOVIE TABLE ---")
tables = pd.read_sql("SELECT * FROM Movie;", conn)
print(tables)

print("\n--- ACTOR TABLE ---")
actors = pd.read_sql("SELECT * FROM Actor;", conn)
print(actors)

print("\n--- MOVIE_ACTOR TABLE ---")
movie_actors = pd.read_sql("SELECT * FROM Movie_Actor;", conn)
print(movie_actors)

print("\n--- DISTINCT GENRES ---")
tab = pd.read_sql("""
SELECT DISTINCT Genre FROM Movie;
""", conn)
print(tab)

print("\n--- DISTINCT COUNTRIES ---")
coun = pd.read_sql("""
SELECT DISTINCT Country FROM Actor;
""", conn)
print(coun)

print("\n--- MOVIES SORTED BY RATING ---")
a = pd.read_sql("""
SELECT * FROM Movie
ORDER BY Rating DESC;
""", conn)
print(a)

print("\n--- MOVIES SORTED BY YEAR ---")
b = pd.read_sql("""
SELECT * FROM Movie
ORDER BY Year ASC;
""", conn)
print(b)

print("\n--- ACTORS SORTED BY AGE ---")
c = pd.read_sql("""
SELECT * FROM Actor
ORDER BY Birth_Year DESC;
""", conn)
print(c)

print("\n--- TOTAL ACTION MOVIES ---")
a = pd.read_sql("""
SELECT COUNT(*) AS Total_Action_Movies
FROM Movie
WHERE Genre = 'Action';
""", conn)
print(a)

print("\n--- TOTAL ANIMATION DURATION ---")
b = pd.read_sql("""
SELECT SUM(Duration) AS Total_Animation_Duration
FROM Movie
WHERE Genre = 'Animation';
""", conn)
print(b)

print("\n--- AVERAGE MOVIE RATING ---")
a = pd.read_sql("""
SELECT AVG(Rating) AS Average_Rating
FROM Movie;
""", conn)
print(a)

print("\n--- AVERAGE ACTION MOVIE DURATION ---")
b = pd.read_sql("""
SELECT AVG(Duration) AS Average_Action_Duration
FROM Movie
WHERE Genre = 'Action';
""", conn)
print(b)

print("\n--- MOVIES IN EACH GENRE ---")
a = pd.read_sql("""
SELECT Genre, COUNT(*) AS Total_Movies
FROM Movie
GROUP BY Genre;
""", conn)
print(a)

print("\n--- AVERAGE RATING OF EACH GENRE ---")
b = pd.read_sql("""
SELECT Genre, AVG(Rating) AS Average_Rating
FROM Movie
GROUP BY Genre;
""", conn)
print(b)

print("\n--- GENRES SORTED BY AVERAGE RATING ---")
c = pd.read_sql("""
SELECT Genre, AVG(Rating) AS Average_Rating
FROM Movie
GROUP BY Genre
ORDER BY Average_Rating DESC;
""", conn)
print(c)

conn.close()
print("\nDatabase connection closed")
