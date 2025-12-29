
# Vehicle Rental System – DBMS Assignment

## 📘 Project Overview
This project helped reinforce core DBMS concepts including relational design, normalization, and advanced SQL querying using PostgreSQL. The goal of this project is to demonstrate understanding of:

- Database design using ERD
- Primary key and foreign key relationships
- SQL queries using JOIN, EXISTS, WHERE, GROUP BY, and HAVING
- PostgreSQL syntax

The system manages **Users**, **Vehicles**, and **Bookings**, following real-world business logic.

---

## 🧱 Database Design
The database consists of three main tables:

1. **Users**
   - Stores user information such as role (Admin/Customer), name, email, password, and phone number.
   - Each user has a unique email.

2. **Vehicles**
   - Stores vehicle details like name, type (Car/Bike/Truck), model, registration number, rental price, and availability status.
   - Each vehicle has a unique registration number.

3. **Bookings**
   - Stores booking details including which user booked which vehicle, rental period, booking status, and total cost.
   - Uses foreign keys to connect Users and Vehicles.

📌 The ERD shows:
- One-to-Many relationship between Users and Bookings
- One-to-Many relationship between Vehicles and Bookings
- Logical One-to-One relationship per booking (one user + one vehicle)

---

## 🗂️ SQL Queries (`queries.sql`)

### Query 1: INNER JOIN
**Purpose:**  
Retrieve booking information along with customer name and vehicle name.

**Concepts Used:**  
`INNER JOIN`

---

### Query 2: NOT EXISTS
**Purpose:**  
Find all vehicles that have never been booked.

**Concepts Used:**  
`NOT EXISTS`

---

### Query 3: WHERE
**Purpose:**  
Retrieve all available vehicles of a specific type (e.g., Car).

**Concepts Used:**  
`SELECT`, `WHERE`

---

### Query 4: GROUP BY & HAVING
**Purpose:**  
Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.

**Concepts Used:**  
`GROUP BY`, `HAVING`, `COUNT`



### 🔗 ERD Diagram Link:  
https://drawsql.app/teams/rahat-diary/diagrams/vehicle-rental-system
