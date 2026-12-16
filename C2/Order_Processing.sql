
-- ============================================================
-- CREATE DATABASE
-- Consider the following six relations for an order-processing
-- database application in a company.
-- ============================================================

DROP DATABASE IF EXISTS Company;
CREATE DATABASE Company;
USE Company;


-- ============================================================
-- CREATE TABLE CUSTOMER
-- ============================================================

CREATE TABLE Customer (
    C_id INT(3) PRIMARY KEY,
    C_name VARCHAR(30),
    City VARCHAR(30)
);

-- Display table structure.
DESC Customer;


-- ============================================================
-- CREATE TABLE ORDERS
-- ============================================================

CREATE TABLE Orders (
    O_id INT(3) PRIMARY KEY,
    O_date DATE,
    C_id INT(3),
    O_amt INT(6),
    FOREIGN KEY (C_id) REFERENCES Customer(C_id)
);

-- Display table structure.
DESC Orders;


-- ============================================================
-- CREATE TABLE ORDER_ITEM
-- ============================================================

CREATE TABLE Order_Item (
    O_id INT(3),
    item_id INT(3) PRIMARY KEY,
    Quantity INT(5),
    FOREIGN KEY (O_id) REFERENCES Orders(O_id)
);

-- Display table structure.
DESC Order_Item;


-- ============================================================
-- CREATE TABLE ITEM
-- ============================================================

CREATE TABLE Item (
    item_id INT(3) PRIMARY KEY,
    unit_price INT(6)
);

-- Display table structure.
DESC Item;


-- ============================================================
-- CREATE TABLE WAREHOUSE
-- ============================================================

CREATE TABLE Warehouse (
    W_id VARCHAR(10) PRIMARY KEY,
    City VARCHAR(30)
);

-- Display table structure.
DESC Warehouse;


-- ============================================================
-- CREATE TABLE SHIPMENT
-- ============================================================

CREATE TABLE Shipment (
    O_id INT(3),
    W_id VARCHAR(10),
    ship_date DATE,
    FOREIGN KEY (O_id) REFERENCES Orders(O_id),
    FOREIGN KEY (W_id) REFERENCES Warehouse(W_id)
);

-- Display table structure.
DESC Shipment;


-- ============================================================
-- INSERT RECORDS INTO THE TABLES
-- ============================================================


-- ============================================================
-- 1. Insert into Customer values.
-- ============================================================

INSERT INTO Customer VALUES
(101, 'Anitha',  'Mysore'),
(102, 'Sumitha', 'Bangalore'),
(103, 'Suresh',  'Mysore'),
(104, 'Sita',    'Mangalore'),
(105, 'Appu',    'Hassan');

-- Display all records.
SELECT * FROM Customer;


-- ============================================================
-- 2. Insert into Orders values.
-- ============================================================

INSERT INTO Orders VALUES
(201, '2026-11-21', 101, 2000),
(202, '2026-11-26', 102, 2020),
(203, '2026-11-22', 103,  200),
(204, '2026-11-30', 104, 4000),
(205, '2026-11-23', 105,  100);

-- Display all records.
SELECT * FROM Orders;


-- ============================================================
-- 3. Insert into Order_Item values.
-- ============================================================

INSERT INTO Order_Item VALUES
(201, 301, 5),
(202, 302, 6),
(203, 303, 7),
(204, 304, 2),
(205, 305, 1);

-- Display all records.
SELECT * FROM Order_Item;


-- ============================================================
-- 4. Insert into Item values.
-- ============================================================

INSERT INTO Item VALUES
(301, 2000),
(302, 2020),
(303,  200),
(304, 4000),
(305,  100);

-- Display all records.
SELECT * FROM Item;


-- ============================================================
-- 5. Insert into Warehouse values.
-- ============================================================

INSERT INTO Warehouse VALUES
('W1', 'Mysore'),
('W2', 'Delhi'),
('W3', 'Bangalore'),
('W4', 'Mangalore'),
('W5', 'Hassan');

-- Display all records.
SELECT * FROM Warehouse;


-- ============================================================
-- 6. Insert into Shipment values.
-- ============================================================

INSERT INTO Shipment VALUES
(201, 'W1', '2026-11-22'),
(202, 'W2', '2026-11-27'),
(203, 'W3', '2026-11-23'),
(204, 'W4', '2026-11-24'),
(205, 'W5', '2026-11-21');

-- Display all records.
SELECT * FROM Shipment;


-- ============================================================
-- QUERIES
-- ============================================================


-- ============================================================
-- 1. List the order ID and shipment date for all orders
-- shipped from warehouse W2.
-- ============================================================

SELECT O_id, ship_date
FROM Shipment
WHERE W_id = 'W2';


-- ============================================================
-- 2. List the warehouse information along with the customer
-- name who ordered the supplied items.
-- ============================================================

SELECT DISTINCT W.W_id, W.City, C.C_name
FROM Warehouse W, Shipment S, Orders O, Customer C
WHERE W.W_id = S.W_id
AND S.O_id = O.O_id
AND O.C_id = C.C_id;


-- ============================================================
-- 3. List the orders that were not shipped within
-- 30 days of ordering.
-- ============================================================

SELECT O.*
FROM Orders O, Shipment S
WHERE O.O_id = S.O_id
AND DATEDIFF(S.ship_date, O.O_date) > 30;


-- ============================================================
-- 4. List the warehouse information from which the customer
-- name and order ID are supplied in the orders list.
-- ============================================================

SELECT DISTINCT W.W_id, W.City, C.C_name, O.O_id
FROM Warehouse W, Shipment S, Orders O, Customer C
WHERE W.W_id = S.W_id
AND S.O_id = O.O_id
AND O.C_id = C.C_id;
