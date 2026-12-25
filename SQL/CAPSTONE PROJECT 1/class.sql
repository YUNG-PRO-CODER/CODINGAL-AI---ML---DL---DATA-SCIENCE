-- 1) Create three tables (if they don’t already exist):
--    a) Salesman table: store salesman id, name, city, commission.
--    b) Customer table: store customer id, customer name, city, grade, and salesman id.
--    c) Orders table: store order number, purchase amount, date, customer id, and salesman id.

-- 2) Insert sample data into each table:
--    a) Use `INSERT INTO ... VALUES` with multiple rows for Salesman.
--    b) Do the same for Customer.
--    c) Do the same for Orders.

-- 3) Write JOIN queries to fetch combined data:
--    a) Match customers and salesmen who are from the same city.
--    b) Link each customer to their salesman using salesman id.
--    c) Show orders where customer city and salesman city are different.
--    d) Show all orders along with customer names.

-- 4) Filtered reports:
--    a) Show customers (with their grade) where grade is present (not NULL).
--    b) Show customers + salesmen where commission lies between 0.12 and 0.14.
--    c) Calculate commission amount for orders where customer grade is 200 or more:
--       - Commission Amount = purchase amount * commission rate.

-- 5) Date-based query:
--    a) Show customer and order details for orders placed on a specific date.

CREATE TABLE IF NOT EXISTS Salesman(
    salesman_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    commission TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Customers(
    customer_id TEXT PRIMARY KEY,
    customers_name TEXT NOT NULL,
    city TEXT NOT NULL,
    grade TEXT NOT NULL,
    salesman_id TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Orders(
    store_order_number TEXT PRIMARY KEY,
    purchase_amount TEXT NOT NULL,
    date_ TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    salesman_id TEXT NOT NULL
);

INSERT OR IGNORE INTO Salesman (salesman_id, name, city, commission) VALUES

("5001","James Hoog","New York","0.15"),
("5002","Nail Knite","Paris","0.13"),
("5005","Pit Alex","London","0.11"),
("5006","Mc Lyon","Paris","0.14"),
("5007","Paul Adam","Rome","0.13"),
("5003","Lauson Hen","San Jose","0.12");

INSERT OR IGNORE INTO Customers (customer_id, customers_name, city, grade, salesman_id) VALUES

("3002","nick rimando","new york","100","5001"),
("3007","brad davis","new york","200","5001"),
("3005","graham zusi","california","200","5002"),
("3008","julian green","london","300","5002"),
("3004","fabian johnson","paris","300","5006"),
("3009","geoff cameron","berlin","100","5003"),
("3003","jozy altidor","moscow","200","5007"),
("3001","brad guzan","london","200","5005");

INSERT OR IGNORE INTO Orders (store_order_number, purchase_amount, date_, customer_id, salesman_id) VALUES

("70001","150.5","2012-10-05","3005","5002"),
("70009","270.65","2012-09-10","3001","5001"),
("70002","65.26","2012-10-05","3002","5003"),
("70004","110.5","2012-08-17","3009","5007"),
("70007","948.5","2012-09-10","3005","5005"),
("70005","2400.6","2012-07-27","3007","5006");

SELECT * FROM Salesman;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- JOIN QUERIES 

SELECT Customers.customers_name, Salesman.name, Salesman.city FROM Customers
JOIN Salesman ON Customers.city = Salesman.city;



