CREATE TABLE Employees (
    Employee_ID INTEGER PRIMARY KEY,
    First_Name TEXT NOT NULL,
    Last_Name TEXT NOT NULL,
    Gender TEXT,
    Age INTEGER,
    Department TEXT,
    Job_Title TEXT,
    Salary INTEGER,
    City TEXT,
    Joining_Date TEXT,
    Email TEXT,
    Experience INTEGER
);

INSERT INTO Employees VALUES
(101, 'Aarav', 'Sharma', 'Male', 28, 'IT', 'Software Developer', 65000, 'Chennai', '2022-04-12', 'aarav@company.com', 5),
(102, 'Priya', 'Verma', 'Female', 32, 'HR', 'HR Manager', 75000, 'Bangalore', '2020-06-15', 'priya@company.com', 8),
(103, 'Rohan', 'Mehta', 'Male', 25, 'Finance', 'Accountant', 45000, 'Mumbai', '2023-01-20', 'rohan@company.com', 3),
(104, 'Ananya', 'Reddy', 'Female', 29, 'IT', 'Data Analyst', 70000, 'Hyderabad', '2021-08-10', 'ananya@company.com', 6),
(105, 'Vikram', 'Singh', 'Male', 35, 'Marketing', 'Marketing Manager', 85000, 'Delhi', '2019-03-05', 'vikram@company.com', 10),
(106, 'Sneha', 'Iyer', 'Female', 26, 'Sales', 'Sales Executive', 40000, 'Chennai', '2023-07-18', 'sneha@company.com', 2),
(107, 'Arjun', 'Nair', 'Male', 31, 'IT', 'System Administrator', 60000, 'Kochi', '2020-11-22', 'arjun@company.com', 7),
(108, 'Kavya', 'Patel', 'Female', 27, 'Finance', 'Financial Analyst', 55000, 'Ahmedabad', '2022-09-14', 'kavya@company.com', 4),
(109, 'Rahul', 'Das', 'Male', 30, 'Sales', 'Sales Manager', 80000, 'Kolkata', '2020-02-11', 'rahul@company.com', 8),
(110, 'Meera', 'Krishnan', 'Female', 24, 'IT', 'Junior Developer', 35000, 'Chennai', '2024-01-08', 'meera@company.com', 1),
(111, 'Aditya', 'Gupta', 'Male', 33, 'Operations', 'Operations Manager', 90000, 'Delhi', '2018-05-17', 'aditya@company.com', 11),
(112, 'Ishita', 'Roy', 'Female', 28, 'Marketing', 'Content Strategist', 52000, 'Mumbai', '2022-03-21', 'ishita@company.com', 5),
(113, 'Karan', 'Malhotra', 'Male', 26, 'IT', 'Cybersecurity Analyst', 68000, 'Bangalore', '2021-12-01', 'karan@company.com', 4),
(114, 'Divya', 'Menon', 'Female', 34, 'HR', 'Recruitment Specialist', 58000, 'Kochi', '2019-07-09', 'divya@company.com', 9),
(115, 'Siddharth', 'Rao', 'Male', 29, 'Finance', 'Finance Manager', 95000, 'Hyderabad', '2018-09-25', 'siddharth@company.com', 9),
(116, 'Pooja', 'Shah', 'Female', 25, 'Sales', 'Sales Executive', 42000, 'Pune', '2023-04-16', 'pooja@company.com', 2),
(117, 'Nikhil', 'Joshi', 'Male', 37, 'Operations', 'Project Manager', 100000, 'Mumbai', '2017-02-13', 'nikhil@company.com', 13),
(118, 'Riya', 'Chatterjee', 'Female', 30, 'IT', 'UI/UX Designer', 62000, 'Kolkata', '2021-05-19', 'riya@company.com', 6),
(119, 'Varun', 'Kapoor', 'Male', 27, 'Marketing', 'SEO Specialist', 48000, 'Delhi', '2022-11-07', 'varun@company.com', 3),
(120, 'Aditi', 'Pillai', 'Female', 31, 'Operations', 'Operations Analyst', 65000, 'Chennai', '2020-08-28', 'aditi@company.com', 7),
(121, 'Manish', 'Yadav', 'Male', 29, 'IT', 'Database Administrator', 72000, 'Pune', '2021-04-03', 'manish@company.com', 6),
(122, 'Neha', 'Bose', 'Female', 26, 'HR', 'HR Executive', 38000, 'Kolkata', '2023-06-12', 'neha@company.com', 2),
(123, 'Dev', 'Kulkarni', 'Male', 32, 'Finance', 'Senior Accountant', 67000, 'Mumbai', '2020-10-15', 'dev@company.com', 8),
(124, 'Tanvi', 'Desai', 'Female', 28, 'Sales', 'Sales Analyst', 50000, 'Ahmedabad', '2022-01-30', 'tanvi@company.com', 4),
(125, 'Sanjay', 'Raman', 'Male', 40, 'Operations', 'General Manager', 120000, 'Chennai', '2015-07-01', 'sanjay@company.com', 16);

SELECT * FROM Employees;
SELECT First_Name, Last_Name, Salary, First_Name || ' ' || Last_Name AS Fullname FROM Employees; 

