/*
============================================================
File Name  : 014_Insert_Account_Interest_Rate.sql
Module     : Account
Table      : account.Account_Interest_Rate
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO account.Account_Interest_Rate
(
    Account_ID,
    Interest_Rate,
    Effective_From,
    Effective_To,
    Rate_Reason
)
VALUES

-- Account 1 - Historical rate
(
    1,
    2.7500,
    '2025-01-10',
    '2025-12-31',
    N'Initial savings account interest rate'
),

-- Account 1 - Current rate
(
    1,
    3.0000,
    '2026-01-01',
    NULL,
    N'Annual interest rate revision'
),

-- Account 2 - Current account
(
    2,
    0.0000,
    '2025-03-15',
    NULL,
    N'Current account does not earn standard interest'
),

-- Account 3 - Savings
(
    3,
    2.7500,
    '2025-02-05',
    NULL,
    N'Savings account interest rate'
),

-- Account 4 - Salary
(
    4,
    2.5000,
    '2025-04-20',
    NULL,
    N'Salary account interest rate'
),

-- Account 5 - Current
(
    5,
    0.0000,
    '2025-05-12',
    NULL,
    N'Current account does not earn standard interest'
),

-- Account 6 - Savings
(
    6,
    2.7500,
    '2025-06-01',
    NULL,
    N'Savings account interest rate'
);
GO