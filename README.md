🏥 Hospital Management System Using MySQL

Video - https://drive.google.com/file/d/1Hd8sPEGIsSFAqDRLx80842SrlFd26av8/view?usp=drive_link

📌 Project Overview

The Hospital Management System is a database management project developed using MySQL. It helps hospital administrators manage patient information, doctor details, appointments, medical records, billing, and departments.

The project uses different SQL concepts to store, manage, retrieve, and analyze hospital data efficiently.

🎯 Objectives

- Manage patient and doctor information.
- Schedule and track patient appointments.
- Maintain medical records and prescriptions.
- Manage hospital billing and payments.
- Organize doctors into different departments.
- Analyze hospital revenue and performance.
- Practice basic and advanced SQL queries.

🛠️ Technologies Used

- Database: MySQL
- Tool: MySQL Workbench
- Language: SQL

🗄️ Database Name

"Hospital_Management"

📊 Database Schema

The project contains 7 tables:

No.| Table Name| Description
1| Patients| Stores patient personal information.
2| Doctors| Stores doctor details and specialization.
3| Appointments| Stores patient appointment details.
4| Medical_Records| Stores diagnosis, prescriptions and treatment details.
5| Billing| Stores invoices and payment information.
6| Departments| Stores hospital department information.
7| Doctor_Department| Connects doctors with their departments.

🔗 Table Relationships

- Patients → Appointments: One patient can have multiple appointments.
- Doctors → Appointments: One doctor can handle multiple appointments.
- Patients → Medical_Records: One patient can have multiple medical records.
- Doctors → Medical_Records: One doctor can create multiple medical records.
- Patients → Billing: One patient can have multiple invoices.
- Appointments → Billing: Appointments are linked with billing records.
- Doctors ↔ Departments: Many-to-many relationship using the Doctor_Department mapping table.

📚 SQL Concepts Implemented

This project covers the following SQL concepts:

1. CRUD Operations

- INSERT
- SELECT
- UPDATE
- DELETE

2. SQL Clauses

- WHERE
- HAVING
- LIMIT

3. SQL Operators

- AND
- OR
- NOT

4. Sorting and Grouping

- ORDER BY
- GROUP BY

5. Aggregate Functions

- SUM()
- AVG()
- MAX()
- MIN()
- COUNT()

6. Keys and Relationships

- Primary Key
- Foreign Key

7. SQL Joins

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN (using UNION)

8. Subqueries

- Nested SELECT queries
- Filtering using subqueries

9. Date and Time Functions

- CURDATE()
- DATE_ADD()
- DATE_SUB()
- DATEDIFF()
- MONTH()
- DATE_FORMAT()

10. String Functions

- UPPER()
- TRIM()
- COALESCE()
- NULLIF()

11. Window Functions

- RANK()
- SUM() OVER()
- COUNT() OVER()

12. CASE Expressions

- Patient Risk Level Classification
- Doctor Experience Categorization

⚙️ How to Run the Project

Follow these steps to execute the project:

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench.
3. Connect to your MySQL Server.
4. Open a new SQL query tab.
5. Open the "hospital_management.sql" file.
6. Execute the database creation query.
7. Execute all table creation queries.
8. Insert the sample data into all tables.
9. Execute the SQL queries one by one.
10. Check the output of each query.

📈 Project Features

- Patient information management.
- Doctor information management.
- Appointment scheduling.
- Medical history management.
- Billing and payment tracking.
- Department management.
- Revenue calculation.
- Doctor performance analysis.
- Patient risk level identification.
- Doctor experience categorization.

🎓 Learning Outcomes

Through this project, I learned how to:

- Create and manage relational databases.
- Design tables using primary and foreign keys.
- Perform CRUD operations.
- Retrieve data using different SQL clauses.
- Work with joins and subqueries.
- Apply aggregate and date functions.
- Use string manipulation functions.
- Implement window functions.
- Analyze data using CASE expressions.

📝 Conclusion

The Hospital Management System demonstrates the practical implementation of SQL concepts through a real-world hospital database scenario. It provides an organized way to manage hospital information and perform useful data analysis using MySQL.
