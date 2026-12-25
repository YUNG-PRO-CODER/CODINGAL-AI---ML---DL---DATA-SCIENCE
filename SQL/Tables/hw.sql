CREATE TABLE IF NOT EXISTS timetable(
    number_of_days TEXT NOT NULL,
    timings TEXT NOT NULL,
    periods TEXT NOT NULL
);

INSERT INTO timetable (number_of_days, timings, periods) VALUES
("1", "8:00 - 9:00", "Maths"),
("2", "9:15 - 10:30", "Science"),
("3", "11:00 - 12:15", "Social Science"),
("4", "12:30 - 13:45", "6th subject"),
("5", "14:00 - 14:15", "English"),
("6", "14:30 - 15:30", "II - LANG");

SELECT * FROM timetable;