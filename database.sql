-- Active: 1797336365399@@127.0.0.1@3306
DROP DATABASE IF EXISTS money_tracker;     -- drop database we use it so we delete the entire database and create another one
CREATE DATABASE money_tracker;             -- we create a new database and give it a name and use it
use money_tracker;
CREATE Table users(
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (                  -- creates a new table and gives it a name 
    id INT PRIMARY KEY AUTO_INCREMENT,     -- id is generated automatically, INT stores whole numbers, AUTO_INCREMENT generates a new key for every new row
    name VARCHAR(100) NOT NULL UNIQUE,     -- must be filled and can store up to 100 characters
    description TEXT                       -- stores loger texts but can be empty cuz there's no NOT NULL
);
CREATE TABLE transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,     -- we create a table with the chosen name
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),     -- decimal store just dicimal values and up to 10 digits and can be 2 numbers after the comma, and check checks if the value satisfies a condition
    description TEXT NOT NULL,             
    type ENUM ('income' , 'expense') NOT NULL,            -- restrict a column to only the too values allowed
    transaction_date DATE NOT NULL,                       -- date must be written like this 'yyyy/mm/dd'
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)   -- establish a relashionship with two tables by referencing a key from another table
);
DESCRIBE                            -- we use it to display the structure of a table
categories;                         -- See the columns, data types, constraints and keys of a table

