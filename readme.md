# Money Tracker

## About the Project

Money Tracker is a personal finance management database project. It allows users to record their income and expenses, organize transactions into categories, and track their financial situation using SQL queries.

## Technologies Used

- MySQL
- SQL

## Database Structure

The database is called `money_tracker` and contains two tables:

### 1. Categories

Stores the different categories of financial transactions.

| Column      | Type         | Description                         |
| ----------- | ------------ | ----------------------------------- |
| id          | INT          | Primary key, auto increment         |
| name        | VARCHAR(100) | Category name (unique and required) |
| description | TEXT         | Category description                |

### 2. Transactions

Stores all income and expense operations.

| Column           | Type          | Description                        |
| ---------------- | ------------- | ---------------------------------- |
| id               | INT           | Primary key, auto increment        |
| amount           | DECIMAL(10,2) | Transaction amount                 |
| description      | TEXT          | Transaction description            |
| type             | ENUM          | Income or expense                  |
| transaction_date | DATE          | Transaction date                   |
| category_id      | INT           | Foreign key referencing categories |

## Features

- Create and manage the database.
- Add categories and transactions.
- Update and delete transactions.
- Display all transactions.
- Filter transactions by type, date, category or description.
- Search for transactions by amount.
- Sort transactions by date or amount.
- Display the highest and latest transactions.
- Calculate total income and expenses.
- Calculate the current balance.
- Calculate the average, minimum and maximum expenses.
- Calculate monthly income and expenses.

## SQL Concepts Used

- CREATE DATABASE / CREATE TABLE
- INSERT INTO / VALUES
- UPDATE / SET
- DELETE FROM
- SELECT / WHERE
- AND / OR
- LIKE / BETWEEN
- ORDER BY / ASC / DESC
- LIMIT
- COUNT() / SUM() / AVG()
- MIN() / MAX()
- MONTH()
- PRIMARY KEY / FOREIGN KEY
- UNIQUE / NOT NULL / CHECK
- INNER JOIN
- Subqueries
- Aliases (AS)

## Project Structure

```text
money-tracker/
│
├── database.sql
├── data.sql
├── queries.sql
└── README.md
```

## Installation and Setup

1. Install MySQL.
2. Open MySQL Workbench or your SQL editor.
3. Run `database.sql` to create the database and tables.
4. Run `data.sql` to add categories and transactions.
5. Run `queries.sql` to test the different SQL queries.

## Author

Developed as part of a Back-End development training project.
