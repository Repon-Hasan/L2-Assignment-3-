Vehicle Rental System – Database Design & SQL Queries
📌 Overview

This assignment evaluates understanding of database design, ERD relationships, and SQL queries using a simplified Vehicle Rental System.

By completing this assignment, you will demonstrate the ability to:

Design an ERD with 1–1, 1–Many, and Many–1 relationships

Identify and use primary keys and foreign keys

Write SQL queries using JOIN, EXISTS, WHERE, GROUP BY, and HAVING

🗂️ System Modules

The system manages the following entities:

Users

Vehicles

Bookings

🧠 Business Logic Requirements
Users Table Must Store

User role (Admin / Customer)

Name, email, password, phone number

Each email must be unique

Vehicles Table Must Store

Vehicle name

Vehicle type (car / bike / truck)

Model year

Registration number (must be unique)

Rental price per day

Availability status (available / rented / maintenance)

Bookings Table Must Store

User who made the booking (FK → Users)

Vehicle that was booked (FK → Vehicles)

Rental start date and end date

Booking status (pending / confirmed / completed / cancelled)

Total booking cost

📐 Part 1: ERD Design (Mandatory)
Required Tables

Users

Vehicles

Bookings

Relationship Requirements

One-to-Many: Users → Bookings

Many-to-One: Bookings → Vehicles

One-to-One (Logical): Each booking links exactly one user and one vehicle

ERD Must Include

Primary Keys (PK)

Foreign Keys (FK)

Relationship cardinality

Status fields (booking status, vehicle availability)

Submission Format

ERD must be created using Lucidchart

Submit a public, shareable ERD link

❗ ERD submission is mandatory (no ERD = 0 marks)

🧪 Part 2: SQL Queries

Refer to the QUERY.md file for sample input and expected output.

Query 1: JOIN

Requirement:

Retrieve booking information along with customer name and vehicle name

Concepts Used:

INNER JOIN

Query 2: EXISTS

Requirement:

Find all vehicles that have never been booked

Concepts Used:

NOT EXISTS

Query 3: WHERE

Requirement:

Retrieve all available vehicles of a specific type (e.g. cars)

Concepts Used:

SELECT, WHERE

Query 4: GROUP BY and HAVING

Requirement:

Find the total number of bookings for each vehicle

Display only vehicles with more than 2 bookings

Concepts Used:

GROUP BY, HAVING, COUNT

🎤 Part 3: Theory Questions (Viva Practice)

📹 Record answers on camera in Bengali or English ⏱️ Spend about 2 minutes per question

This is a safe space to practice — confidence grows every time you speak.

Questions

What is a foreign key and why is it important in relational databases?

What is the difference between WHERE and HAVING clauses in SQL?

What is a primary key and what are its characteristics?

What is the difference between INNER JOIN and LEFT JOIN in SQL?
