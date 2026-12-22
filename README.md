# 🗄️ DBMS Practical Assignments — PostgreSQL & Database Design

A structured collection of **10 PostgreSQL practical programs (2 per unit across 5 units)** covering database architecture, relational modeling, SQL programming, normalization, transactions, PL/pgSQL procedures, triggers, and role-based access control.

---

## 👤 Student & Environment Details

| Field | Details |
| :--- | :--- |
| **Name** | `Ashutosh Jha` |
| **Roll Number** | `RU-25-10320` |
| **Database Platform** | PostgreSQL `16.x` (Compatible with PostgreSQL 14+) |
| **Tools Used** | `psql` CLI / pgAdmin 4 |
| **Attempted Practicals** | 10 Total (2 per Unit × 5 Units) |

---

## 📋 Practicals Index

### Unit 1: Introduction to Databases & Database Environment

| Q# | Practical Title | Script | Key Concepts |
| :---: | :--- | :--- | :--- |
| **1.1** | University Database Blueprint | [`Unit_1_Q1_1.sql`](./Unit_1/Unit_1_Q1_1.sql) | 3-Schema Architecture, Views, Logical & Physical Data Independence |
| **1.2** | Relational Database Design for a Clinic | [`Unit_1_Q1_2.sql`](./Unit_1/Unit_1_Q1_2.sql) | Data Dictionary, Schema vs. Instance, Referential Integrity |

### Unit 2: Entity Relationship Model & Relational Model

| Q# | Practical Title | Script | Key Concepts |
| :---: | :--- | :--- | :--- |
| **2.2** | Relational Model, Keys & Integrity Constraints | [`Unit_2_Q2_2.sql`](./Unit_2/Unit_2_Q2_2.sql) | Candidate / Primary / Foreign Keys, Domain / Entity / Referential Constraints |
| **2.3** | Relational Algebra Query Workbench | [`Unit_2_Q2_3.sql`](./Unit_2/Unit_2_Q2_3.sql) | Selection, Projection, Joins, Set Operations & Division |

### Unit 3: SQL Programming

| Q# | Practical Title | Script | Key Concepts |
| :---: | :--- | :--- | :--- |
| **3.1** | Academic Records: DDL, DML & Constraints | [`Unit_3_Q3_1.sql`](./Unit_3/Unit_3_Q3_1.sql) | `CREATE`, `ALTER`, `INSERT`, `UPDATE`, `DELETE`, `CHECK`, `UNIQUE` |
| **3.2** | Retail Analytics Using Joins, Subqueries & Aggregates | [`Unit_3_Q3_2.sql`](./Unit_3/Unit_3_Q3_2.sql) | `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, Subqueries |

### Unit 4: Normalization & Transactions

| Q# | Practical Title | Script | Key Concepts |
| :---: | :--- | :--- | :--- |
| **4.2** | Normalization Case Study: 1NF to BCNF | [`Unit_4_Q4_2.sql`](./Unit_4/Unit_4_Q4_2.sql) | 1NF → 2NF → 3NF → BCNF Decomposition, Lossless Join |
| **4.3** | Transaction Schedule & Concurrency Control Simulator | [`Unit_4_Q4_3.sql`](./Unit_4/Unit_4_Q4_3.sql) | ACID, `BEGIN`, `COMMIT`, `ROLLBACK`, `SELECT ... FOR UPDATE` |

### Unit 5: Database Programming, Security & Modern Applications

| Q# | Practical Title | Script | Key Concepts |
| :---: | :--- | :--- | :--- |
| **5.1** | PL/pgSQL Stored Procedure & Function Toolkit | [`Unit_5_Q5_1.sql`](./Unit_5/Unit_5_Q5_1.sql) | Functions, Procedures, Cursors, Loops, Exception Handling |
| **5.2** | Automated Audit Trail Using Triggers | [`Unit_5_Q5_2.sql`](./Unit_5/Unit_5_Q5_2.sql) | `AFTER UPDATE / DELETE` Triggers, Roles, `GRANT`, Least Privilege |

---

## 📂 Repository Structure

```text
DBMS-Practical-<YourName>-<RollNo>/
│
├── README.md
│
├── Unit_1/
│   ├── Unit_1_Q1_1.sql
│   ├── Unit_1_Q1_2.sql
│
│
├── Unit_2/
│   ├── Unit_2_Q2_2.sql
│   ├── Unit_2_Q2_3.sql
│   
│
├── Unit_3/
│   ├── Unit_3_Q3_1.sql
│   ├── Unit_3_Q3_2.sql
│  
│
├── Unit_4/
│   ├── Unit_4_Q4_2.sql
│   ├── Unit_4_Q4_3.sql
│  
│
└── Unit_5/
    ├── Unit_5_Q5_1.sql
    ├── Unit_5_Q5_2.sql
```

---

## ⚙️ Requirements

- PostgreSQL 14 or later
- pgAdmin 4 or PostgreSQL `psql` command-line tool
- Visual Studio Code (Optional)

---

## 🚀 How to Run

1. Install PostgreSQL and ensure the database server is running.
2. Open pgAdmin 4 or connect using the `psql` CLI.
3. Create or select the required database.
4. Open the desired `.sql` file.
5. Execute the SQL script.
6. Verify the output and save screenshots in the respective `outputs/` directory.

### Using psql

```bash
psql -U postgres -d your_database -f Unit_1/Unit_1_Q1_1.sql
```

Replace `your_database` with your actual database name.

---

## 🎯 Learning Outcomes

- Understand the three-schema database architecture.
- Design relational databases using ER modeling and relational concepts.
- Implement primary keys, foreign keys, and integrity constraints.
- Write SQL queries using joins, subqueries, and aggregate functions.
- Apply normalization techniques from 1NF to BCNF.
- Understand transaction management and ACID properties.
- Develop stored procedures, functions, and triggers using PL/pgSQL.
- Implement database security using roles and privileges.
- Maintain automated audit trails for database operations.

---

## 📌 Note

These practical assignments are intended for academic learning, DBMS laboratory practice, and PostgreSQL-based database development.

**Database Management Systems | PostgreSQL | SQL | PL/pgSQL**

