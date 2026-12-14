-- ============================================================
-- Project: PR. 2 Data Transformer
-- Description: Corporate Data Analysis System (MySQL 8.0+)
-- ============================================================

-- 1. Create & Select Database
CREATE DATABASE IF NOT EXISTS data_transformer;
USE data_transformer;

-- ============================================================
-- 2. Table Creation & Sample Data (5 Rows Each)
-- ============================================================

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'John', 'Miller', '  john.miller@email.com  ', '2023-01-10'),
(4, 'Emily', 'Davis', 'emily.davis@email.com', '2023-05-22'),
(5, 'Michael', 'Wilson', 'michael.wilson@email.com', '2024-02-14');

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-15', 650.00),
(104, 3, '2024-01-20', 1250.00),
(105, 4, '2024-06-10', 450.25);

-- Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10, 2)
);

INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'Robert', 'Taylor', 'IT', '2019-07-01', 75000.00),
(4, 'Laura', 'Anderson', 'Marketing', '2022-04-12', 48000.00),
(5, 'David', 'Thomas', 'Finance', '2020-11-05', 62000.00);

-- ============================================================
-- 3. Queries to Perform (1 - 17)
-- ============================================================

-- 1. INNER JOIN: Retrieve all orders and customer details where orders exist
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any)
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.CustomerID, c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching
-- (Simulated in MySQL using UNION of LEFT JOIN and RIGHT JOIN)
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 5. Subquery: Find customers who have placed orders worth more than the average amount
SELECT DISTINCT c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);

-- 6. Subquery: Find employees with salaries above the average salary
SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 7. Extract the year and month from the OrderDate
SELECT OrderID, OrderDate, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth
FROM Orders;

-- 8. Calculate the difference in days between OrderDate and the current date
SELECT OrderID, OrderDate, DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders;

-- 9. Format the OrderDate to a more readable format ('DD-MMM-YYYY')
SELECT OrderID, OrderDate, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedOrderDate
FROM Orders;

-- 10. Concatenate FirstName and LastName to form a full name
SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- 11. Replace part of a string (replace 'John' with 'Jonathan')
SELECT CustomerID, FirstName, REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName
FROM Customers;

-- 12. Convert FirstName to uppercase and LastName to lowercase
SELECT CustomerID, UPPER(FirstName) AS UpperFirstName, LOWER(LastName) AS LowerLastName
FROM Customers;

-- 13. Trim extra spaces from the Email field
SELECT CustomerID, Email AS OriginalEmail, TRIM(Email) AS TrimmedEmail
FROM Customers;

-- 14. Calculate the running total of TotalAmount for each order
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

-- 15. Rank orders based on TotalAmount using the RANK() function
SELECT OrderID, CustomerID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

-- 16. Assign a discount based on TotalAmount (> 1000: 10% off, > 500: 5% off)
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% off'
           WHEN TotalAmount > 500 THEN '5% off'
           ELSE 'No discount'
       END AS DiscountTier,
       CASE
           WHEN TotalAmount > 1000 THEN ROUND(TotalAmount * 0.90, 2)
           WHEN TotalAmount > 500 THEN ROUND(TotalAmount * 0.95, 2)
           ELSE TotalAmount
       END AS FinalAmount
FROM Orders;

-- 17. Categorize employees' salaries as High, Medium, or Low
SELECT EmployeeID, FirstName, LastName, Department, Salary,
       CASE
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 52000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;