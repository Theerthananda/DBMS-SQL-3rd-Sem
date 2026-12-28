# 🎓 III Semester DBMS Practicals — MySQL

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
![Practicals](https://img.shields.io/badge/Practicals-07-success?style=for-the-badge)
![Semester](https://img.shields.io/badge/Semester-III-blueviolet?style=for-the-badge)
![Purpose](https://img.shields.io/badge/Purpose-Educational-yellow?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Verify_Before_Use-red?style=for-the-badge)

---

# 🚨 IMPORTANT WARNING — READ BEFORE USING 🚨

> [!CAUTION]
> ## ⚠️ DO NOT BLINDLY COPY OR EXECUTE THESE PROGRAMS
>
> - ❌ These programs are **NOT an official college or university answer key.**
> - ❌ The author does **NOT guarantee 100% correctness** of every SQL query.
> - ❌ Some queries may contain logical errors, syntax errors or incorrect assumptions.
> - ❌ Some questions may have been interpreted differently from the original laboratory manual.
> - ❌ Sample data and expected outputs may differ from your academic requirements.
> - ❌ Successfully executing a program does not guarantee that the answer is academically correct.
>
> ### 🔴 VERIFY EVERY PROGRAM BEFORE USING IT IN YOUR EXAMINATION, LAB RECORD OR ASSIGNMENT.
>
> **Students are responsible for independently checking, understanding, testing and correcting the programs before submission.**

> [!CAUTION]
> **DATABASE DELETION WARNING**
>
> All seven SQL scripts contain the following command.
>
> ```sql
> DROP DATABASE IF EXISTS database_name;
> ```
>
> Executing these scripts will permanently delete any existing database with the same name, including its tables and stored records.
>
> - Back up important databases before execution.
> - Use a separate MySQL practice environment.
> - Never execute these scripts on a production database.
> - Review the database name before running any script.
>
> **The author provides no guarantee against data loss resulting from execution.**

> [!WARNING]
> ## 📢 Academic Responsibility
>
> This repository is provided exclusively for **learning, reference, revision and peer study**.
>
> Always compare the programs with your original practical questions, laboratory manual and faculty instructions.
>
> **UNDERSTAND → VERIFY → EXECUTE → SUBMIT**

---

## 📖 About the Repository

A collection of **III Semester Database Management Systems (DBMS) practical programs** implemented using MySQL.

This repository contains SQL programs covering database creation, table management, data manipulation, aggregate functions, conditional expressions, relational database design, joins, constraints, billing calculations and business applications.

Each practical includes sample records and SQL queries with explanatory comments to support practical learning, examination preparation and revision.

---

## 📑 Table of Contents

- [Repository Contents](#-repository-contents)
- [Practical Details](#-practical-details)
- [Database and Table Overview](#-database-and-table-overview)
- [SQL Concepts Covered](#-sql-concepts-covered)
- [Software Requirements](#-software-requirements)
- [How to Execute](#-how-to-execute)
- [Verify the Results](#-verify-the-results)
- [Learning Outcomes](#-learning-outcomes)
- [Important Instructions](#-important-instructions)
- [Suggested Practice Method](#-suggested-practice-method)
- [Disclaimer](#-disclaimer)
- [Credits and Copyright](#-credits-and-copyright)

---

## 📂 Repository Contents

| No. | File Name | Practical Name |
|:---:|---|---|
| 01 | [students.sql](students.sql) | Student Marks Management |
| 02 | [person.sql](person.sql) | Person Information Management |
| 03 | [company.sql](company.sql) | Company and Department Management |
| 04 | [electricity_info.sql](electricity_info.sql) | Electricity Billing System |
| 05 | [employee.sql](employee.sql) | Employee Information Management |
| 06 | [Order_Processing.sql](Order_Processing.sql) | Order Processing System |
| 07 | [sales_person.sql](sales_person.sql) | Salesperson and Business Trip Management |

---

## 📚 Practical Details

### 01. Student Marks Management

📄 **File:** [students.sql](students.sql)

**Database:** `college`  
**Table:** `studentsinfo`

#### Operations

- Create a student database and table.
- Insert 10 student records.
- Display the table structure using `DESC`.
- Add total, percentage and result columns.
- Calculate total marks and percentage.
- Determine PASS or FAIL using `CASE`.
- Display passed and failed students separately.
- Count passed and failed students.
- Retrieve students scoring below 60%.

> [!NOTE]
> A student must score at least 35 marks in each of the six subjects to pass.

---

### 02. Person Information Management

📄 **File:** [person.sql](person.sql)

**Database:** `person_details`  
**Table:** `person`

#### Operations

- Create and populate a person table.
- Retrieve specific columns.
- Display unique values using `DISTINCT`.
- Sort records using `ORDER BY`.
- Filter records using `WHERE`.
- Perform pattern matching using `LIKE`.
- Retrieve records using `IN`.
- Count records using `COUNT()`.
- Modify and delete existing records.
- Add new columns using `ALTER TABLE`.

---

### 03. Company and Department Management

📄 **File:** [company.sql](company.sql)

**Database:** `company`  
**Tables:** `employee`, `department`

#### Operations

- Create employee and department tables.
- Insert employee and department records.
- Retrieve employee details based on designation.
- Sort employee names in ascending and descending order.
- Filter employees based on salary and department.
- Retrieve employees based on their location.
- Perform joins between employee and department tables.
- Calculate average, total and minimum salaries.
- Retrieve employees working in Sales and Research departments.
- Update employee addresses.
- Identify employees without supervisors.

---

### 04. Electricity Billing System

📄 **File:** [electricity_info.sql](electricity_info.sql)

**Database:** `electricity_info`  
**Table:** `electricitybill`

#### Operations

- Create an electricity billing database.
- Store customer and electricity consumption details.
- Insert sample billing records.
- Add bill amount and due date columns.
- Calculate electricity charges using `CASE`.
- Apply minimum billing charges.
- Calculate payment due dates using `DATE_ADD()`.
- Display the final electricity bill.

#### Electricity Billing Rules

| Description | Charges |
|---|---:|
| Minimum bill amount | ₹250 |
| First 100 units | ₹4.50 per unit |
| Additional units above 100 | ₹5.50 per unit |
| Payment due date | 15 days after billing |

---

### 05. Employee Information Management

📄 **File:** [employee.sql](employee.sql)

**Database:** `employee_db`  
**Table:** `employee_info`

#### Operations

- Create an employee information table.
- Store employee qualifications, salary and designation.
- Insert five employee records.
- Add city, project and work location columns.
- Update employee information.
- Count employees working as Software Engineers.
- Retrieve employees living in Mysore.
- Count employees assigned to Project 1 or Project 2.
- Retrieve employees living in Hassan and working in Bangalore.

---

### 06. Order Processing System

📄 **File:** [Order_Processing.sql](Order_Processing.sql)

**Database:** `Company`

#### Tables

| Table | Description |
|---|---|
| `Customer` | Stores customer information |
| `Orders` | Stores customer order details |
| `Order_Item` | Stores ordered items and quantities |
| `Item` | Stores item prices |
| `Warehouse` | Stores warehouse locations |
| `Shipment` | Stores order shipment details |

#### Operations

- Create a relational database with six tables.
- Define primary key and foreign key constraints.
- Insert sample records into all tables.
- Retrieve orders shipped from warehouse W2.
- Display warehouse and customer information.
- Retrieve orders shipped more than 30 days after the order date.
- Perform multiple-table joins.
- Calculate date differences using `DATEDIFF()`.
- Retrieve warehouse, customer and order details.

> [!WARNING]
> The sample shipment date for Order ID `204` occurs before its order date.
> Verify the sample records before performing date-based calculations.

---

### 07. Salesperson and Business Trip Management

📄 **File:** [sales_person.sql](sales_person.sql)

**Database:** `Salesperson`

#### Tables

| Table | Description |
|---|---|
| `Salesperson` | Stores salesperson information |
| `Trips` | Stores business trip details |
| `Expenses` | Stores expenses incurred during trips |

#### Operations

- Create a database for managing business trips.
- Establish relationships using primary and foreign keys.
- Insert salesperson, trip and expense records.
- Retrieve trips with total expenses exceeding ₹5,000.
- Display the SSN and names of salespersons who travelled to San Francisco.
- Calculate the total trip expenses incurred by Raju.
- Perform multiple-table joins.
- Group records using `GROUP BY`.
- Filter grouped results using `HAVING`.
- Calculate total expenses using `SUM()`.

> [!WARNING]
> Trip ID `106` contains a return date earlier than its departure date.
> The destination is also recorded as `Bangalore1`.
> Verify these sample values against the original practical question.

---

## 🗄️ Database and Table Overview

| No. | Database | Tables | Table Count |
|:---:|---|---|:---:|
| 01 | `college` | studentsinfo | 1 |
| 02 | `person_details` | person | 1 |
| 03 | `company` | employee, department | 2 |
| 04 | `electricity_info` | electricitybill | 1 |
| 05 | `employee_db` | employee_info | 1 |
| 06 | `Company` | Customer, Orders, Order_Item, Item, Warehouse, Shipment | 6 |
| 07 | `Salesperson` | Salesperson, Trips, Expenses | 3 |
| | **Total** | **7 Practicals** | **15** |

> [!CAUTION]
> ## 🚨 DATABASE NAME CONFLICT
>
> The following two programs use database names that differ only in capitalization.
>
> | File | Database Name |
> |---|---|
> | `company.sql` | `company` |
> | `Order_Processing.sql` | `Company` |
>
> On case-insensitive MySQL installations, including typical Windows installations, both names refer to the same database.
>
> **Executing one program can permanently delete the tables and records created by the other program.**
>
> Run them in separate practice environments or use distinct database names in your own working copies.

---

## 💡 SQL Concepts Covered

### 1. Data Definition Language (DDL)

| Command | Purpose |
|---|---|
| `CREATE DATABASE` | Create a database |
| `CREATE TABLE` | Create a table |
| `ALTER TABLE` | Modify table structure |
| `DROP DATABASE` | Delete an existing database |

### 2. Data Manipulation Language (DML)

| Command | Purpose |
|---|---|
| `INSERT INTO` | Insert new records |
| `UPDATE` | Modify existing records |
| `DELETE` | Delete records |

### 3. Data Query Language (DQL)

| Command | Purpose |
|---|---|
| `SELECT` | Retrieve records |
| `WHERE` | Filter records |
| `DISTINCT` | Remove duplicate results |
| `ORDER BY` | Sort records |
| `GROUP BY` | Group related records |
| `HAVING` | Filter grouped results |

### 4. Aggregate Functions

| Function | Purpose |
|---|---|
| `COUNT()` | Count records |
| `SUM()` | Calculate total values |
| `AVG()` | Calculate average values |
| `MIN()` | Find the minimum value |

### 5. Operators and Conditional Expressions

- `AND`, `OR`, `NOT`
- `IN`, `NOT IN`
- `BETWEEN`
- `LIKE`
- `IS NULL`
- `CASE`
- Arithmetic operators
- Comparison operators

### 6. Relational Database Concepts

- Primary Key
- Foreign Key
- Referential Integrity
- Table Relationships
- Inner Joins
- Multiple-Table Joins

### 7. Date Functions

| Function | Purpose |
|---|---|
| `DATE_ADD()` | Add a specified interval to a date |
| `DATEDIFF()` | Calculate the difference between two dates |

---

## 🛠️ Software Requirements

| Component | Requirement |
|---|---|
| Database Management System | MySQL Server 8.x |
| Programming Language | SQL |
| Operating System | Windows, Linux or macOS |
| SQL Client | MySQL Command-Line Client or MySQL Workbench |
| Text Editor | VS Code, Notepad++ or any text editor |
| File Extension | `.sql` |

### Useful Downloads

- [MySQL Community Server](https://dev.mysql.com/downloads/mysql/)
- [MySQL Workbench](https://dev.mysql.com/downloads/workbench/)
- [Visual Studio Code](https://code.visualstudio.com/)

---

## 🚀 How to Execute

> [!CAUTION]
> # 🛑 STOP — CHECK BEFORE EXECUTION
>
> Every SQL file in this repository contains a database deletion command.
>
> Before executing any program, confirm the following.
>
> - [ ] I have read the complete SQL script.
> - [ ] I have checked the database name.
> - [ ] I have backed up important databases.
> - [ ] I am using a practice environment.
> - [ ] I understand the effect of `DROP DATABASE`.
> - [ ] I have verified the practical question.
>
> **Proceed only after understanding the consequences of execution.**

### Method 1 — MySQL Command-Line Client

**Step 1.** Open MySQL Command-Line Client and enter your password.

**Step 2.** Execute the required SQL file using the `SOURCE` command.

Assuming the project folder is located at `D:\III SEM DB`, choose the required practical.

#### Student Marks Management

```sql
SOURCE D:/III SEM DB/students.sql;
```

#### Person Information Management

```sql
SOURCE D:/III SEM DB/person.sql;
```

#### Company and Department Management

```sql
SOURCE D:/III SEM DB/company.sql;
```

#### Electricity Billing System

```sql
SOURCE D:/III SEM DB/electricity_info.sql;
```

#### Employee Information Management

```sql
SOURCE D:/III SEM DB/employee.sql;
```

#### Order Processing System

```sql
SOURCE D:/III SEM DB/Order_Processing.sql;
```

#### Salesperson Management

```sql
SOURCE D:/III SEM DB/sales_person.sql;
```

> [!TIP]
> Replace the file path according to your system location.
> Forward slashes work well in MySQL `SOURCE` paths on Windows.

### Method 2 — MySQL Workbench

1. Open MySQL Workbench.
2. Connect to your MySQL Server.
3. Select **File → Open SQL Script**.
4. Choose the required `.sql` file.
5. Review the database creation and deletion statements.
6. Click the ⚡ **Execute** button.
7. View the results in the Result Grid.

### Method 3 — Windows Command Prompt

Open Command Prompt and execute the following command.

```bat
mysql -u root -p < "D:\III SEM DB\students.sql"
```

Enter your MySQL password when prompted.

Ensure that `mysql.exe` is available in your system's PATH.

---

## 🔍 Verify the Results

### Display Available Databases

```sql
SHOW DATABASES;
```

### Check the Current Database

```sql
SELECT DATABASE();
```

### Student Database

```sql
USE college;
SHOW TABLES;
DESC studentsinfo;
SELECT * FROM studentsinfo;
```

### Person Database

```sql
USE person_details;
SHOW TABLES;
DESC person;
SELECT * FROM person;
```

### Company Database

```sql
USE company;
SHOW TABLES;
DESC employee;
DESC department;
SELECT * FROM employee;
SELECT * FROM department;
```

### Electricity Billing Database

```sql
USE electricity_info;
SHOW TABLES;
DESC electricitybill;
SELECT * FROM electricitybill;
```

### Employee Database

```sql
USE employee_db;
SHOW TABLES;
DESC employee_info;
SELECT * FROM employee_info;
```

### Order Processing Database

```sql
USE Company;
SHOW TABLES;

SELECT * FROM Customer;
SELECT * FROM Orders;
SELECT * FROM Order_Item;
SELECT * FROM Item;
SELECT * FROM Warehouse;
SELECT * FROM Shipment;
```

### Salesperson Database

```sql
USE Salesperson;
SHOW TABLES;

SELECT * FROM Salesperson;
SELECT * FROM Trips;
SELECT * FROM Expenses;
```

---

## 🎯 Learning Outcomes

After completing these practicals, students should be able to:

- Create and manage MySQL databases.
- Design tables using appropriate data types.
- Perform insertion, retrieval, modification and deletion operations.
- Apply SQL constraints and maintain relationships between tables.
- Write queries using aggregate functions.
- Perform single-table and multiple-table queries.
- Implement conditional calculations.
- Apply grouping, filtering and sorting techniques.
- Perform date-based calculations.
- Develop SQL solutions for practical business scenarios.

---

## ⚠️ Important Instructions

- Read each SQL script before executing it.
- Execute one practical at a time.
- All scripts recreate their respective databases.
- Existing databases with matching names will be permanently deleted.
- Be careful with the `company` and `Company` database name conflict.
- Some sample records contain date inconsistencies.
- Verify the sample data before performing calculations.
- The scripts are written using MySQL syntax.
- Other database systems may require syntax modifications.
- Verify each query against your original laboratory assignment.
- Consult your faculty whenever a question or solution is unclear.

---

## 📖 Suggested Practice Method

1. Read the practical question carefully.
2. Understand the database and table structure.
3. Identify the required SQL commands.
4. Predict the expected output.
5. Execute the SQL query.
6. Compare the actual and expected results.
7. Identify and correct possible errors.
8. Practise writing the query independently.

> [!TIP]
> Focus on understanding the logic behind each query.
> This will help you handle modified questions during practical examinations and viva voce.

---

## 📢 Disclaimer

> [!CAUTION]
> ## 🚨 NO GUARANTEE OF CORRECTNESS
>
> This repository is intended exclusively for educational purposes, practical examination preparation, revision and peer learning.
>
> The SQL programs are provided for reference and may contain errors, incomplete solutions, incorrect assumptions or differences in question interpretation.
>
> **The author does not guarantee any of the following.**
>
> - 100% accuracy of SQL programs.
> - Error-free execution.
> - Correctness of all sample outputs.
> - Compatibility with every MySQL version.
> - Compliance with every college or university syllabus.
> - Acceptance by faculty or examiners.
> - Any particular examination result or marks.
>
> This repository is an independent educational resource and is not an official publication of any college, university or educational institution.
>
> **Students must independently review, test and verify every program before using it for academic purposes.**

---

## 🐞 Errors and Corrections

If you identify any mistakes in this repository, including:

- SQL syntax errors
- Logical errors
- Incorrect sample data
- Incorrect table relationships
- Missing queries
- Incorrect calculations
- Differences from the original practical question

Please raise a GitHub Issue with the following details.

1. SQL file name
2. Practical question number
3. Description of the problem
4. Expected output
5. Suggested correction, if available

Constructive feedback and verified corrections are appreciated.

---

## 👨‍💻 Credits and Copyright

| Details | Information |
|---|---|
| **Created by** | [Theerthananda](https://theerthananda.github.io/) |
| **Subject** | Database Management Systems |
| **Semester** | III Semester |
| **Technology** | MySQL |
| **Total Practicals** | 7 |
| **Total Table Definitions** | 15 |
| **Purpose** | Academic Learning and SQL Practice |

---

> [!WARNING]
> ## 🔴 FINAL REMINDER
>
> **DO NOT BLINDLY COPY THESE PROGRAMS INTO YOUR LAB RECORD, ASSIGNMENT OR PRACTICAL EXAMINATION.**
>
> These programs may contain mistakes.
>
> Please verify every question, query, table structure, calculation and output with your original laboratory manual and faculty instructions.
>
> **USE AT YOUR OWN RESPONSIBILITY.**

---

<div align="center">

### ⭐ If you find this repository helpful, consider giving it a star!

**Learn • Understand • Practice • Verify • Improve**

Made with ❤️ for DBMS Learners

**Copyright © 2026 [Theerthananda](https://theerthananda.github.io/). All rights reserved.**

![Educational](https://img.shields.io/badge/For-Educational_Use_Only-blue?style=for-the-badge)
![Warning](https://img.shields.io/badge/Warning-Verify_Before_Use-red?style=for-the-badge)

</div>