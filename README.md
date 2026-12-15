# 🚀 DATA TRANSFORMER – SQL PROJECT

<p align="center">
  <img src="https://img.shields.io/badge/Project-Data%20Transformer-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Level-Beginner-green?style=for-the-badge" />
</p>

<p align="center">
  **Transforming Data into Meaningful Information**
</p>

---

## 📌 TABLE OF CONTENTS

1. About the Project
2. Project Overview
3. Project Objectives
4. Project Features
5. Technologies Used
6. Database Information
7. Database Structure
8. Table Descriptions
9. SQL Concepts Covered
10. Important SQL Concepts Explained
11. Project Workflow
12. How to Run the Project
13. Expected Results
14. Learning Outcomes
15. Real-World Applications
16. Future Improvements
17. Project Folder Structure
18. Author

---

## 📖 1. ABOUT THE PROJECT

**Data Transformer** is a SQL-based corporate data analysis project developed using MySQL.

The main purpose of this project is to understand how SQL is used to manage, retrieve, combine, and transform data in a relational database.

The project works with three main categories of business information:

- 👤 Customer Information
- 🛒 Sales and Order Information
- 👨‍💼 Employee Information

It includes practical SQL operations such as joins, subqueries, aggregate functions, date functions, string functions, window functions, and CASE statements.

This project provides hands-on experience in writing and executing SQL queries using MySQL Workbench.

---

## 🎯 2. PROJECT OVERVIEW

The project simulates a simple corporate database system.

It contains three main tables:

| Table Name | Description |
|---|---|
| Customers | Stores customer details |
| Orders | Stores customer order information |
| Employees | Stores employee information |

These tables are used to perform different SQL operations and analyze business-related information.

### Main Activities

- Creating a database.
- Creating relational tables.
- Inserting sample records.
- Retrieving information.
- Combining multiple tables.
- Performing calculations.
- Transforming data.
- Ranking and categorizing records.

---

## 🎯 3. PROJECT OBJECTIVES

The main objectives of this project are:

- Understand database management using MySQL.
- Learn how relational databases work.
- Create tables using SQL queries.
- Understand primary and foreign keys.
- Perform different types of joins.
- Write nested queries and subqueries.
- Apply aggregate functions.
- Work with date and string functions.
- Calculate running totals.
- Rank records using window functions.
- Categorize data using CASE statements.
- Develop practical SQL problem-solving skills.

---

## ⭐ 4. PROJECT FEATURES

### 👤 Customer Management

- Stores customer information.
- Maintains customer email addresses.
- Records registration dates.
- Connects customers with their orders.

### 🛒 Order Management

- Stores order details.
- Maintains order dates.
- Tracks total order amounts.
- Retrieves customer order information.

### 👨‍💼 Employee Management

- Stores employee information.
- Maintains department details.
- Records joining dates.
- Analyzes employee salaries.

### 📊 Data Analysis

- Performs different SQL joins.
- Finds above-average records.
- Extracts date information.
- Manipulates string values.
- Calculates running totals.
- Ranks orders.
- Categorizes discounts and salaries.

---

## 🛠️ 5. TECHNOLOGIES USED

| Technology | Purpose |
|---|---|
| MySQL | Database Management |
| MySQL Workbench | Writing and Executing Queries |
| SQL | Data Retrieval and Analysis |
| GitHub | Project Hosting |
| Markdown | Documentation |

### Requirements

- MySQL Server
- MySQL Workbench
- Basic SQL Knowledge
- Computer or Laptop

---

## 🗄️ 6. DATABASE INFORMATION

**Database Name:** `data_transformer`

The database contains three main tables:

1. `customers`
2. `orders`
3. `employees`

### Database Creation

```sql
create database data_transformer;

use data_transformer;
```

### Database Relationship

The Customers and Orders tables are connected using the `customerid` column.

The Employees table stores independent employee information.

---

## 📋 7. DATABASE STRUCTURE

### 👤 Customers Table

The Customers table stores customer-related information.

**Table Name:** `customers`

| Column | Data Type | Description |
|---|---|---|
| customerid | INT | Unique Customer ID |
| firstname | VARCHAR(50) | First Name |
| lastname | VARCHAR(50) | Last Name |
| email | VARCHAR(100) | Customer Email |
| registrationdate | DATE | Registration Date |

### SQL Code

```sql
create table customers (
    customerid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    registrationdate date
);
```

### Sample Records

| CustomerID | FirstName | LastName |
|---|---|---|
| 1 | John | Doe |
| 2 | Jane | Smith |

---

### 🛒 Orders Table

The Orders table stores customer purchase information.

**Table Name:** `orders`

| Column | Data Type | Description |
|---|---|---|
| orderid | INT | Unique Order ID |
| customerid | INT | Customer Reference |
| orderdate | DATE | Order Date |
| totalamount | DECIMAL(10,2) | Order Amount |

### SQL Code

```sql
create table orders (
    orderid int primary key,
    customerid int,
    orderdate date,
    totalamount decimal(10,2),
    foreign key (customerid) references customers(customerid)
);
```

### Sample Records

| OrderID | CustomerID | OrderDate | TotalAmount |
|---|---|---|---|
| 101 | 1 | 2023-07-01 | 150.50 |
| 102 | 2 | 2023-07-03 | 200.75 |

---

### 👨‍💼 Employees Table

The Employees table stores employee-related information.

**Table Name:** `employees`

| Column | Data Type | Description |
|---|---|---|
| employeeid | INT | Unique Employee ID |
| firstname | VARCHAR(50) | First Name |
| lastname | VARCHAR(50) | Last Name |
| department | VARCHAR(50) | Department |
| hiredate | DATE | Joining Date |
| salary | DECIMAL(10,2) | Employee Salary |

### SQL Code

```sql
create table employees (
    employeeid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    department varchar(50),
    hiredate date,
    salary decimal(10,2)
);
```

### Sample Records

| EmployeeID | FirstName | LastName | Department | Salary |
|---|---|---|---|---|
| 1 | Mark | Johnson | Sales | 50000 |
| 2 | Susan | Lee | HR | 55000 |

---

## 🧠 8. SQL CONCEPTS COVERED

This project includes 17 practical SQL tasks.

| No. | SQL Concept |
|---|---|
| 1 | INNER JOIN |
| 2 | LEFT JOIN |
| 3 | RIGHT JOIN |
| 4 | FULL OUTER JOIN using UNION |
| 5 | Subquery |
| 6 | Average Salary Analysis |
| 7 | YEAR() and MONTH() |
| 8 | DATEDIFF() |
| 9 | DATE_FORMAT() |
| 10 | CONCAT() |
| 11 | REPLACE() |
| 12 | UPPER() and LOWER() |
| 13 | TRIM() |
| 14 | SUM() OVER() |
| 15 | RANK() |
| 16 | CASE Statement for Discounts |
| 17 | CASE Statement for Salary Categories |

---

## 📚 9. IMPORTANT SQL CONCEPTS EXPLAINED

### 1. SQL JOINS

Joins combine information from multiple tables using related columns.

- **INNER JOIN:** Returns matching records from both tables.
- **LEFT JOIN:** Returns all records from the left table.
- **RIGHT JOIN:** Returns all records from the right table.
- **FULL OUTER JOIN:** Returns matching and non-matching records from both tables.

MySQL does not directly support FULL OUTER JOIN, so UNION is used with LEFT JOIN and RIGHT JOIN.

### 2. SUBQUERIES

A subquery is a query written inside another SQL query.

It helps retrieve information based on the result of another query.

**Project Example:** Finding customers who placed orders above the average order amount.

### 3. AGGREGATE FUNCTIONS

Aggregate functions perform calculations on multiple records.

| Function | Description |
|---|---|
| AVG() | Calculates average |
| SUM() | Calculates total |
| COUNT() | Counts records |
| MAX() | Finds maximum value |
| MIN() | Finds minimum value |

**Project Example:** Finding employees whose salary is above the average salary.

### 4. DATE FUNCTIONS

Date functions extract and manipulate date-related information.

| Function | Description |
|---|---|
| YEAR() | Extracts year |
| MONTH() | Extracts month |
| DATEDIFF() | Calculates date difference |
| DATE_FORMAT() | Changes date format |

**Project Example:** Extracting the year and month from order dates.

### 5. STRING FUNCTIONS

String functions manipulate text values.

| Function | Description |
|---|---|
| CONCAT() | Combines text |
| REPLACE() | Replaces specific text |
| UPPER() | Converts text to uppercase |
| LOWER() | Converts text to lowercase |
| TRIM() | Removes leading and trailing spaces |

**Project Example:** Combining first name and last name into a full name.

### 6. WINDOW FUNCTIONS

Window functions perform calculations across multiple rows without combining them into one result.

- `SUM() OVER()` – Calculates a running total.
- `RANK()` – Assigns rankings based on values.

**Project Example:** Calculating running order totals and ranking orders by amount.

### 7. CASE STATEMENT

The CASE statement applies conditions and returns different results.

**Discount Calculation:**

- Amount above 100 – 10% off.
- Amount above 50 – 5% off.
- Otherwise – No discount.

**Salary Categorization:**

- Above 50000 – High.
- Above 30000 – Medium.
- Otherwise – Low.

### 8. PRIMARY KEY AND FOREIGN KEY

- **Primary Key:** Uniquely identifies each record in a table.
- **Foreign Key:** Connects two tables using a related column.

In this project, `customerid` connects the Customers and Orders tables.

---

## ⚙️ 10. PROJECT WORKFLOW

The project follows these steps:

1. Create the database.
2. Create the Customers table.
3. Create the Orders table.
4. Create the Employees table.
5. Insert sample records.
6. Perform different SQL joins.
7. Execute subqueries.
8. Apply date and string functions.
9. Calculate running totals.
10. Rank order records.
11. Categorize discounts and salaries.
12. Verify query results.

---

## 💻 11. HOW TO RUN THE PROJECT

Follow these steps to execute the project.

**Step 1:** Install MySQL Server.

**Step 2:** Install MySQL Workbench.

**Step 3:** Open MySQL Workbench.

**Step 4:** Connect to your MySQL server.

**Step 5:** Open a new SQL query tab.

**Step 6:** Open the `data_transformer.sql` file.

**Step 7:** Execute the SQL code.

**Step 8:** Check the output in the Result Grid.

**Step 9:** Execute the analytical queries one by one.

**Step 10:** Verify the results.

### MySQL Version

MySQL 8.0 or later is recommended because the project uses window functions.

---

## 📊 12. EXPECTED RESULTS

After executing the queries, the following results can be obtained:

| Operation | Expected Result |
|---|---|
| INNER JOIN | Matching customer and order records |
| LEFT JOIN | All customers with matching orders |
| RIGHT JOIN | All orders with matching customers |
| FULL OUTER JOIN | All records from both tables |
| Subquery | Above-average customer orders |
| AVG() | Average salary calculation |
| YEAR() | Order year |
| MONTH() | Order month |
| DATEDIFF() | Difference between dates |
| DATE_FORMAT() | Formatted date |
| CONCAT() | Combined full name |
| REPLACE() | Replaced text |
| UPPER() | Uppercase text |
| LOWER() | Lowercase text |
| TRIM() | Trimmed text |
| SUM() OVER() | Running total |
| RANK() | Order ranking |
| CASE | Discount and salary categories |

---

## 🎓 13. LEARNING OUTCOMES

Through this project, I gained practical experience in:

- Creating and managing databases.
- Working with relational tables.
- Understanding primary and foreign keys.
- Combining tables using different joins.
- Writing nested SQL queries.
- Using aggregate functions.
- Manipulating date and string values.
- Applying window functions.
- Ranking and categorizing records.
- Analyzing customer, order, and employee information.

This project helped me improve my SQL knowledge and understand its practical applications in data analysis.

---

## 🌍 14. REAL-WORLD APPLICATIONS

The SQL concepts used in this project can be applied in different business environments.

### 🛍️ Retail Businesses
Analyzing customer purchases and order information.

### 🏢 Corporate Organizations
Managing employee details and salary information.

### 📦 Sales Departments
Analyzing orders and transaction amounts.

### 👥 Customer Management
Maintaining customer information and purchase history.

### 📊 Data Analysis
Retrieving, transforming, and analyzing structured data.

---

## 🚀 15. FUTURE IMPROVEMENTS

Some features that can be added in the future:

- Add more customer and order records.
- Perform monthly sales analysis.
- Create SQL views.
- Implement stored procedures.
- Add triggers.
- Perform department-wise salary analysis.
- Connect the database with Power BI.
- Create interactive business dashboards.

---

## 📁 16. PROJECT FOLDER STRUCTURE

```text
Data-Transformer/
│
├── README.md
│
├── data_transformer.sql
│
└── screenshots/
    │
    ├── database.png
    ├── customers_table.png
    ├── orders_table.png
    ├── employees_table.png
    ├── joins.png
    └── sql_queries.png
```

### File Information

| File | Description |
|---|---|
| README.md | Project Documentation |
| data_transformer.sql | Complete SQL Code |
| screenshots/ | Project Output Screenshots |

---

## 📝 17. IMPORTANT NOTES

- The project uses MySQL as its database.
- The database name is `data_transformer`.
- The project contains three main tables.
- Sample records are used for testing.
- Customers and Orders are connected through CustomerID.
- FULL OUTER JOIN is implemented using UNION.
- Window functions require MySQL 8.0 or later.
- Salary and discount categories use assumed conditions.

---

## 👨‍💻 18. OUTPUT:

<img width="523" height="140" alt="TOTAL(SUM)" src="https://github.com/user-attachments/assets/ed87488f-cfba-4142-8795-c7dc6f9624dd" />
<img width="848" height="120" alt="RIGHT JOIN" src="https://github.com/user-attachments/assets/067a1082-5581-41f8-bfe2-8594f6d97c8b" />
<img width="542" height="133" alt="REPLACE" src="https://github.com/user-attachments/assets/56d01a4c-2fd7-49e1-9e9b-273aa230915b" />
<img width="471" height="162" alt="RANK" src="https://github.com/user-attachments/assets/5f30932a-81f7-4aa5-b667-b5204fb507d2" />
<img width="774" height="159" alt="LEFT JOIN" src="https://github.com/user-attachments/assets/d8aa1540-71cd-4fcb-882c-b7e7612322cb" />
<img width="754" height="153" alt="INNER JOIN" src="https://github.com/user-attachments/assets/439f5cad-a6a6-4141-9487-82acd6c12398" />
<img width="817" height="140" alt="FULL OUTER JOIN" src="https://github.com/user-attachments/assets/01718751-d8d3-41e4-b421-b7f87576bc56" />
<img width="420" height="137" alt="DISCOUNT" src="https://github.com/user-attachments/assets/cab2389b-fb8a-4855-82da-5bbd9b6fb7e9" />
<img width="500" height="145" alt="CONCAT" src="https://github.com/user-attachments/assets/40a47b0a-d0ca-4a92-95f5-36bf637025cf" />
<img width="482" height="87" alt="AVG" src="https://github.com/user-attachments/assets/9a15aa10-8ed0-4ae3-8def-ee47db0af380" />

### Skills Practiced

- SQL
- MySQL
- Database Management
- Data Analysis

### Connect With Me

- GitHub: [My GitHub Profile](https://github.com/)
- LinkedIn: [My LinkedIn Profile](https://www.linkedin.com/)

---

## ⭐ SUPPORT

If you find this project useful, consider giving this repository a ⭐ on GitHub.

Your support is appreciated!

---

<p align="center">

  **DATA TRANSFORMER**

  *Transforming Data into Meaningful Information.*

  **THANK YOU FOR VISITING!**

</p>
