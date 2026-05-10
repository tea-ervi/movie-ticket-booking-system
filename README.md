# Movie Ticket Booking System

A comprehensive cinema management system featuring both relational (PostgreSQL) and document-oriented (MongoDB) database implementations.

## 📂 Project Structure

- **/sql**: Database schema, initial data, and optimization indexes for PostgreSQL.
- **/nosql**: Sample collections and data structures for MongoDB.
- **/src**: Java source code for the application logic.
- **/ER diagram**: Visual representation of the database architecture.
- **/business rules**: Documentation of the system's logic and requirements.
- **/relational schema**: Relational database model in .docx and relational schema defenition in .xlsx.

---

## 🚀 How to Run the Project

### 1. PostgreSQL Setup (Relational DB)
1. Open **pgAdmin 4** or any SQL terminal.
2. Create a new database (e.g., `cinema_db`).
3. Open the Query Tool and execute the scripts in the following order:
   - Execute `sql/schema.sql` (to create tables and constraints).
   - Execute `sql/data.sql` (to populate the database with sample data).
   - Execute `sql/indexes.sql` (to apply performance optimizations).

### 2. MongoDB Setup (NoSQL DB)
1. Open **MongoDB Compass**.
2. Create a new database named `movie_db`.
3. Create the following collections: `booking`, `cinema`, `customer`, `movie`, `showtime`, and `staff`.
4. Import the corresponding `.json` files located in the `/nosql` folder into each collection.

### 3. Application Execution (Java)
1. Ensure you have **JDK 24** and **Maven** installed.
2. Open the project in an IDE (IntelliJ IDEA, Eclipse, or VS Code).
3. Update the database credentials (URL, username, password) in the `Main.java` or configuration file if necessary.
4. Run `mvn install` to download dependencies (PostgreSQL and MongoDB drivers).
5. Run the `Main.java` file to start the application.

---

## 🛠 Features
- **Relational Integrity**: Strict data validation using PRIMARY/FOREIGN keys and CHECK constraints.
- **Performance Optimization**: B-Tree indexing for fast movie and schedule searches.
- **Hybrid NoSQL Approach**: Optimized document structures using both Embedding and Referencing patterns.
- **Hierarchical Staff Management**: Support for manager-subordinate relationships within cinemas.

## 💻 Tech Stack
- **Languages**: Java, SQL.
- **Databases**: PostgreSQL 18, MongoDB 8.0+.
- **Tools**: Maven, pgAdmin 4, MongoDB Compass, Draw.io.