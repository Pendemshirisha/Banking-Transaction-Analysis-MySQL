CREATE DATABASE banking_analysis;
USE banking_analysis;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

# CREATE ACCOUNTS TABLE

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(50),
    balance DECIMAL(12,2),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

# CREATE TRANSACTIONS TABLE

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    transaction_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (account_id)
    REFERENCES accounts(account_id)
);

# INSERT CUSTOMER RECORDS
INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'Hyderabad', 'rahul@example.com'),
(2, 'Priya Reddy', 'Chennai', 'priya@example.com'),
(3, 'Arjun Kumar', 'Bangalore', 'arjun@example.com'),
(4, 'Sneha Patel', 'Mumbai', 'sneha@example.com'),
(5, 'Kiran Rao', 'Hyderabad', 'kiran@example.com'),
(6, 'Anjali Verma', 'Delhi', 'anjali@example.com');

# INSERT ACCOUNT RECORDS

INSERT INTO accounts VALUES
(101, 1, 'Savings', 50000),
(102, 2, 'Current', 75000),
(103, 3, 'Savings', 60000),
(104, 4, 'Savings', 40000),
(105, 5, 'Current', 90000),
(106, 6, 'Savings', 35000);

# INSERT TRANSACTION RECORDS

INSERT INTO transactions VALUES
(1001, 101, 'Deposit', 10000, '2026-01-05', 'Success'),
(1002, 101, 'Withdrawal', 3000, '2026-01-10', 'Success'),
(1003, 102, 'Deposit', 15000, '2026-01-12', 'Success'),
(1004, 102, 'Withdrawal', 5000, '2026-01-15', 'Success'),
(1005, 103, 'Deposit', 20000, '2026-02-02', 'Success'),
(1006, 103, 'Withdrawal', 4000, '2026-02-08', 'Success'),
(1007, 104, 'Deposit', 12000, '2026-02-12', 'Success'),
(1008, 104, 'Withdrawal', 2000, '2026-02-15', 'Failed'),
(1009, 105, 'Deposit', 25000, '2026-03-01', 'Success'),
(1010, 105, 'Withdrawal', 7000, '2026-03-05', 'Success'),
(1011, 106, 'Deposit', 8000, '2026-03-10', 'Success'),
(1012, 106, 'Withdrawal', 1500, '2026-03-15', 'Success'),
(1013, 101, 'Deposit', 18000, '2026-04-01', 'Success'),
(1014, 102, 'Withdrawal', 9000, '2026-04-05', 'Success'),
(1015, 103, 'Deposit', 30000, '2026-04-10', 'Success'),
(1016, 104, 'Withdrawal', 4500, '2026-04-12', 'Success'),
(1017, 105, 'Deposit', 100000, '2026-04-15', 'Success'),
(1018, 106, 'Withdrawal', 2500, '2026-04-20', 'Success'),
(1019, 101, 'Withdrawal', 2000, '2026-05-01', 'Success'),
(1020, 102, 'Deposit', 22000, '2026-05-05', 'Success');

# CHECK YOUR RECORDS

SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;


# Q1. fIND THE TOTAL NUMBER OF TRANSACTIONS
SELECT COUNT(*) AS total_transactions
FROM transactions;

# Q2.Calculate total deposit amount

SELECT SUM(amount) AS total_deposits
FROM transactions
WHERE transaction_type = 'Deposit'
AND status = 'Success';

# Q3. Calculate total withdrawal amount

SELECT SUM(amount) AS total_withdrawals
FROM transactions
WHERE transaction_type = 'Withdrawal'
AND status = 'Success';

# Q4.Find the highest transaction amount

SELECT MAX(amount) AS highest_transaction
FROM transactions
WHERE status = 'Success';

# Q5.Find customer-wise total transactions

SELECT
    c.customer_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_amount
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
WHERE t.status = 'Success'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transaction_amount DESC;

# Q6.Find city-wise total deposits

SELECT
    c.city,
    SUM(t.amount) AS total_deposits
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
WHERE t.transaction_type = 'Deposit'
AND t.status = 'Success'
GROUP BY c.city
ORDER BY total_deposits DESC;

# Q7.Find monthly transaction trends

SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
WHERE status = 'Success'
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;

# Q8.Find the most common transaction type

SELECT
    transaction_type,
    COUNT(*) AS transaction_count
FROM transactions
WHERE status = 'Success'
GROUP BY transaction_type
ORDER BY transaction_count DESC;

# Q9.FIND ACCOUNTS WITH NO TRANSACTIONS

SELECT
    a.account_id,
    c.customer_name,
    a.account_type
FROM accounts a
JOIN customers c
    ON a.customer_id = c.customer_id
LEFT JOIN transactions t
    ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;

# Q10.Identify unusually large transactions for review

SELECT
    transaction_id,
    account_id,
    amount,
    transaction_date
FROM transactions
WHERE amount >= 50000
AND status = 'Success'
ORDER BY amount DESC;

# Q11.Rank customers based on transaction amount 
WITH customer_totals AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(t.amount) AS total_amount
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    JOIN transactions t
        ON a.account_id = t.account_id
    WHERE t.status = 'Success'
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    total_amount,
    RANK() OVER (
        ORDER BY total_amount DESC
    ) AS customer_rank
FROM customer_totals;

# Q12. Find average transaction amount 

SELECT
    transaction_type,
    AVG(amount) AS average_amount
FROM transactions
WHERE status = 'Success'
GROUP BY transaction_type;















