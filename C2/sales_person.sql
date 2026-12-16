-- ============================================================
-- CREATE DATABASE
-- Consider the following relations for a database that keeps
-- track of business trips of salespersons in a sales office.
-- ============================================================

DROP DATABASE IF EXISTS Salesperson;
CREATE DATABASE Salesperson;
USE Salesperson;


-- ============================================================
-- CREATE TABLE SALESPERSON
-- Create table Salesperson.
-- ============================================================

CREATE TABLE Salesperson (
    SSN VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(30),
    Start_year INT(4),
    Dept_no INT(3)
);

-- Display table structure.
DESC Salesperson;


-- ============================================================
-- CREATE TABLE TRIPS
-- Create table Trips with primary key and foreign key.
-- ============================================================

CREATE TABLE Trips (
    SSN VARCHAR(10),
    From_city VARCHAR(30),
    To_city VARCHAR(30),
    Departure_date DATE,
    Return_date DATE,
    Trip_id INT(3),
    PRIMARY KEY (Trip_id),
    FOREIGN KEY (SSN) REFERENCES Salesperson(SSN)
);

-- Display table structure.
DESC Trips;


-- ============================================================
-- CREATE TABLE EXPENSES
-- Create table Expenses with foreign key.
-- ============================================================

CREATE TABLE Expenses (
    Trip_id INT(3),
    Account_id INT(3),
    Amount INT(6),
    FOREIGN KEY (Trip_id) REFERENCES Trips(Trip_id)
);

-- Display table structure.
DESC Expenses;


-- ============================================================
-- INSERT RECORDS INTO THE TABLES
-- ============================================================


-- ============================================================
-- 1. Insert values into Salesperson table.
-- ============================================================

INSERT INTO Salesperson VALUES
('S101', 'Raju',   2020, 10),
('S102', 'Arjun',  2021, 20),
('S103', 'Priya',  2019, 10),
('S104', 'Rani',   2022, 30),
('S105', 'Kiran',  2023, 20);

-- Display all records.
SELECT * FROM Salesperson;


-- ============================================================
-- 2. Insert values into Trips table.
-- ============================================================

INSERT INTO Trips VALUES
('S101', 'Mysore',    'Bangalore',    '2026-01-05', '2026-01-07', 101),
('S102', 'Mysore',    'Delhi',        '2026-02-10', '2026-02-15', 102),
('S103', 'Bangalore', 'San Francisco','2026-03-01', '2026-03-09', 103),
('S104', 'Mysore',    'San Francisco','2026-04-01', '2026-04-05', 104),
('S105', 'Hassan',    'Mumbai',       '2026-05-01', '2026-05-04', 105);

-- Display all records.
SELECT * FROM Trips;


-- ============================================================
-- 3. Insert values into Expenses table.
-- ============================================================

INSERT INTO Expenses VALUES
(101, 1,  5000),
(102, 2, 10000),
(103, 3,  7500),
(104, 1,  2500),
(105, 2,  4000);

-- Display all records.
SELECT * FROM Expenses;


-- ============================================================
-- QUERIES
-- ============================================================


-- ============================================================
-- 1. Give the details (all attributes of Trip relation) for
-- trips whose expenses exceed Rs. 5000.
-- ============================================================

SELECT *
FROM Trips
WHERE Trip_id IN (
    SELECT Trip_id
    FROM Expenses
    GROUP BY Trip_id
    HAVING SUM(Amount) > 5000
);


-- ============================================================
-- 2. Print the SSN and the name of the salesperson who made
-- trips to San Francisco.
-- ============================================================

SELECT SSN, Name
FROM Salesperson
WHERE SSN IN (
    SELECT SSN
    FROM Trips
    WHERE To_city = 'San Francisco'
);


-- ============================================================
-- 3. Print the total trip expenses incurred by the
-- salesperson with the name Raju.
-- ============================================================

SELECT SUM(Amount)
FROM Expenses
WHERE Trip_id IN (
    SELECT Trip_id
    FROM Trips
    WHERE SSN IN (
        SELECT SSN
        FROM Salesperson
        WHERE Name = 'Raju'
    )
);