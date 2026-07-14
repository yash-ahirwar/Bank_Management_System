-- Bank Management System;

-- Tables: customers, accounts, transactions;

-- concepts used: JOIN, Sub-queries, Transactions;

# first, i'll create a database and tables and then, insert the data in tables;

CREATE DATABASE bank_management;
USE bank_management;

-- customer;

CREATE TABLE customers(
customer_id INT PRIMARY KEY,
name VARCHAR(100),
city VARCHAR(50)
);

-- account;

CREATE TABLE accounts(
account_id INT PRIMARY KEY,
customer_id INT,
balance DECIMAL (10, 2),
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id)
);

-- transaction;

CREATE TABLE transaction(
transaction_id INT PRIMARY KEY,
account_id INT,
amount DECIMAL(10, 2),
transaction_type VARCHAR(20),
transaction_date DATE,
FOREIGN KEY (account_id)
REFERENCES accounts(account_id)
);

-- data insertion inside these tables;

INSERT INTO customers VALUES
(1, 'Anita Krishan', 'Chennai'),
(2, 'Shwetabh Gangwar', 'Delhi');

INSERT INTO accounts VALUES
(101, 1, 150000),
(102, 2, 275000);

INSERT INTO transaction VALUES
(1001, 101, 45000, 'deposit', '2026-07-01'),
(1002, 101, 75000, 'withdraw', '2026-07-06'),
(1003, 102, 35000, 'deposit', '2026-07-10');

## we can see all the tables here:
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transaction;

-- to view all transaction by the person, we use JOIN command;

SELECT c.name, a.account_id, t.amount, t.transaction_type
FROM transaction t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id;

-- total balance per customer;

SELECT c.name, sum(a.balance) AS total_balance 
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.name;

-- total balance per customer;

SELECT c.name, SUM(t.amount) AS total_deposit
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transaction t ON a.account_id = t.account_id
WHERE transaction_type = 'deposit'
GROUP BY c.name;

-- total deposit to the bank;

SELECT SUM(amount) AS total_deposit
FROM transaction
WHERE transaction_type = 'deposit';

-- total withdrawal from the bank;

SELECT SUM(amount) as total_withdrawal
FROM transaction
WHERE transaction_type = 'withdraw';

-- recent transactions;

SELECT *
FROM transaction
ORDER BY transaction_date DESC;
