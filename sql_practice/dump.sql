CREATE DATABASE IF NOT EXISTS leetcode_practice;
USE leetcode_practice;

-- 1. Combine Two Tables
CREATE TABLE IF NOT EXISTS Person (personId INT PRIMARY KEY, firstName VARCHAR(255), lastName VARCHAR(255));
CREATE TABLE IF NOT EXISTS Address (addressId INT PRIMARY KEY, personId INT, city VARCHAR(255), state VARCHAR(255));
TRUNCATE TABLE Person; TRUNCATE TABLE Address;
INSERT INTO Person VALUES (1, 'Allen', 'Wang'), (2, 'Bob', 'Alice');
INSERT INTO Address VALUES (1, 2, 'New York City', 'New York');

-- 2 & 3. Second/Nth Highest Salary & 6. Employees/Managers
-- (Using one unified Employee table that covers all cases)
DROP TABLE IF EXISTS Employee;
CREATE TABLE Employee (id INT PRIMARY KEY, name VARCHAR(255), salary INT, managerId INT, departmentId INT);
INSERT INTO Employee VALUES 
(1, 'Joe', 70000, 3, 1), (2, 'Henry', 80000, 4, 2), 
(3, 'Sam', 60000, NULL, 1), (4, 'Max', 90000, NULL, 1),
(5, 'Janet', 69000, NULL, 1), (6, 'Randy', 85000, NULL, 1);

-- 4. Rank Scores
CREATE TABLE IF NOT EXISTS Scores (id INT PRIMARY KEY, score DECIMAL(5,2));
TRUNCATE TABLE Scores;
INSERT INTO Scores VALUES (1, 3.50), (2, 3.65), (3, 4.00), (4, 3.85), (5, 4.00), (6, 3.65);

-- 5. Consecutive Numbers
CREATE TABLE IF NOT EXISTS Logs (id INT PRIMARY KEY, num INT);
TRUNCATE TABLE Logs;
INSERT INTO Logs VALUES (1,1),(2,1),(3,1),(4,2),(5,1),(6,2),(7,2);

-- 7. Duplicate Emails
CREATE TABLE IF NOT EXISTS Person_Emails (id INT PRIMARY KEY, email VARCHAR(255));
TRUNCATE TABLE Person_Emails;
INSERT INTO Person_Emails VALUES (1, 'a@b.com'), (2, 'c@d.com'), (3, 'a@b.com');

-- 8. Customers Who Never Order
CREATE TABLE IF NOT EXISTS Customers (id INT PRIMARY KEY, name VARCHAR(255));
CREATE TABLE IF NOT EXISTS Orders (id INT PRIMARY KEY, customerId INT);
TRUNCATE TABLE Customers; TRUNCATE TABLE Orders;
INSERT INTO Customers VALUES (1, 'Joe'), (2, 'Henry'), (3, 'Sam'), (4, 'Max');
INSERT INTO Orders VALUES (1, 3), (2, 1);

-- 9. Department Highest Salary
CREATE TABLE IF NOT EXISTS Department (id INT PRIMARY KEY, name VARCHAR(255));
TRUNCATE TABLE Department;
INSERT INTO Department VALUES (1, 'IT'), (2, 'Sales');

-- 10. Exchange Seats
CREATE TABLE IF NOT EXISTS Seat (id INT PRIMARY KEY, student VARCHAR(255));
TRUNCATE TABLE Seat;
INSERT INTO Seat VALUES (1, 'Abbot'), (2, 'Doris'), (3, 'Emerson'), (4, 'Green'), (5, 'Jeames');

-- 11. Swap Salary
CREATE TABLE IF NOT EXISTS Salary (id INT PRIMARY KEY, name VARCHAR(255), sex ENUM('m', 'f'), salary INT);
TRUNCATE TABLE Salary;
INSERT INTO Salary VALUES (1, 'A', 'm', 2500), (2, 'B', 'f', 1500), (3, 'C', 'm', 5500), (4, 'D', 'f', 500);