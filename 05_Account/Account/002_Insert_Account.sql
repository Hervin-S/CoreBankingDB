/*
============================================================
File Name  : 002_Insert_Account.sql
Module     : Account
Table      : account.Account
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Inserts sample customer bank accounts.
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO account.Account
(
    Account_Number,
    Customer_ID,
    Account_Type_ID,
    Account_Status_ID,
    Currency_ID,
    Opening_Date,
    Closing_Date,
    Current_Balance,
    Minimum_Balance,
    Is_Active
)
VALUES

-- Hervin - Savings Account
(
    '100000000001',
    1,
    1,
    1,
    1,
    '2025-01-10',
    NULL,
    75000.0000,
    1000.0000,
    1
),

-- Hervin - Current Account
(
    '100000000002',
    1,
    2,
    1,
    1,
    '2025-03-15',
    NULL,
    250000.0000,
    10000.0000,
    1
),

-- Rahul - Savings Account
(
    '100000000003',
    2,
    1,
    1,
    1,
    '2025-02-05',
    NULL,
    125000.0000,
    1000.0000,
    1
),

-- Priya - Salary Account
(
    '100000000004',
    3,
    3,
    1,
    1,
    '2025-04-20',
    NULL,
    85000.0000,
    0.0000,
    1
),

-- Arun - Current Account
(
    '100000000005',
    4,
    2,
    1,
    1,
    '2025-05-12',
    NULL,
    500000.0000,
    10000.0000,
    1
),

-- Sneha - Savings Account
(
    '100000000006',
    5,
    1,
    1,
    1,
    '2025-06-01',
    NULL,
    95000.0000,
    1000.0000,
    1
);

GO