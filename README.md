# PROJECT 2 data_transformer


<img width="1200" height="628" alt="AnimatedLogoCodingGIFbyDataCamp" src="https://github.com/user-attachments/assets/cd8ebb43-c58a-4d9a-b856-fd15739799c1" />


**Author:** Janvi Tejani
**Project:** Data Digger
**Technology:** MySQL 8.0+
**Tool:** MySQL Workbench
**Course:** Computer Science and Engineering

---

## 1. Project Overview


**Data Transformer** simulates a **Corporate Data Analysis System** built in MySQL. It models three core business domains:

- 👥 **Customer Information Management** — tracking customer profiles and registration timelines
- 🛒 **Sales Transaction Processing** — analyzing order values, running totals, rankings, and discount tiers
- 💼 **Employee Performance & Compensation** — benchmarking salaries against company averages and pay bands

---

## 🗂️ Database Architecture (ER Diagram)

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date RegistrationDate
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar FirstName
        varchar LastName
        varchar Department
        date HireDate
        decimal Salary
    }

```


## **📊 Tables Included (5 Sample Records Each)** 

>> Customers (PK: CustomerID) — Stores customer names, emails, and registration dates.

>> Orders (PK: OrderID, FK: CustomerID) — Tracks sales transactions, dates, and order totals.

>> Employees (PK: EmployeeID) — Manages staff departments, hire dates, and salaries.

## 🧠 Queries Implemented (17 Tasks)

## 🔗 1. Relational Joins

INNER JOIN — Retrieve all orders paired with matching customer details.

LEFT JOIN — List all customers and their corresponding orders (including customers with no orders).

RIGHT JOIN — List all orders and their corresponding customer details.

FULL OUTER JOIN — Combine all customers and orders regardless of matches (simulated in MySQL via UNION).

## 🔍 2. Subqueries

High-Value Customers — Find customers who placed orders worth more than the overall average TotalAmount.

Above-Average Earners — Identify employees earning more than the company-wide average Salary.

## 📅 3. Date & Time Functions

YEAR() & MONTH() — Extract the year and month from OrderDate.

DATEDIFF() & CURDATE() — Calculate days elapsed between OrderDate and the current date.

DATE_FORMAT() — Format OrderDate into a readable DD-MMM-YYYY format (e.g., 01-Jul-2023).

## 🔤 4. String Manipulation

CONCAT() — Combine FirstName and LastName into a FullName.

REPLACE() — Replace 'John' with 'Jonathan' in FirstName.

UPPER() & LOWER() — Convert FirstName to uppercase and LastName to lowercase.

TRIM() — Strip leading and trailing whitespace from the Email field.


## 📈 5. Window Functions & Conditional Logic

Running Total (SUM() OVER) — Calculate the chronological cumulative TotalAmount across orders.

Order Ranking (RANK() OVER) — Rank orders from highest to lowest TotalAmount.

Discount Tiers (CASE) — Assign 10% off for orders > 1000, 5% off for > 500, and No discount otherwise.

Salary Categories (CASE) — Classify employee salaries into High, Medium, or Low.

## 📝 Assumptions

>> MySQL Version: Built for MySQL 8.0+ to support window functions (SUM() OVER, RANK() OVER).

>> Full Outer Join Workaround (Query 4): Since MySQL does not support a native FULL OUTER JOIN keyword, it is implemented by combining LEFT JOIN and RIGHT JOIN with UNION.

>> Expanded Sample Data: Added 3 extra records per table (5 rows each) to test real edge cases—including an unmatched customer (CustomerID = 5), untrimmed whitespace in Email (CustomerID = 3), and all discount and salary tiers.

>> Salary Classification Thresholds (Query 17):

🟢 High: Salary >= 70,000

🟡 Medium: 52,000 <= Salary < 70,000

🔴 Low: Salary < 52,000

## 🚀 How to Run
Clone or download this repository:

Bash
git clone [https://github.com/](https://github.com/)<your-username>/data_transformer.git
Open data_transformer.sql in MySQL Workbench.

Run the entire script (Ctrl + Shift + Enter) to create the data_transformer database, insert all sample data, and execute all 17 queries.

## Built with ❤️ using MySQL Workbench

<img width="480" height="480" alt="WithLoveHugGIFbyamba-amba" src="https://github.com/user-attachments/assets/8ce4a065-3c67-42aa-bcc9-6719909f04c6" />
