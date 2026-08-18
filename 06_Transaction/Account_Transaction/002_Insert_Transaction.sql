/*
============================================================
File Name  : 002_Insert_Transaction.sql
Module     : Transaction
Table      : banking.Account_Transaction
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Inserts sample banking transactions.
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO banking.Account_Transaction
(
    Transaction_Number,
    Account_ID,
    Transaction_Type_ID,
    Transaction_Status_ID,
    Transaction_Channel_ID,
    Currency_ID,
    Transaction_Date,
    Amount,
    Description,
    Reference_Number,
    External_Reference_Number
)
VALUES

-- 1. Deposit into Hervin's Savings Account
(
    'TXN000000000001',
    1,
    1,
    3,
    1,
    1,
    '2026-01-10 09:30:00',
    50000.0000,
    N'Initial cash deposit',
    'REF000001',
    NULL
),

-- 2. ATM Withdrawal
(
    'TXN000000000002',
    1,
    2,
    3,
    2,
    1,
    '2026-01-11 10:15:00',
    5000.0000,
    N'ATM cash withdrawal',
    'REF000002',
    'ATM202601110001'
),

-- 3. UPI Payment
(
    'TXN000000000003',
    1,
    4,
    3,
    3,
    1,
    '2026-01-12 14:20:00',
    2500.0000,
    N'UPI merchant payment',
    'REF000003',
    'UPI202601120001'
),

-- 4. Deposit into Rahul's Savings Account
(
    'TXN000000000004',
    3,
    1,
    3,
    1,
    1,
    '2026-01-13 11:00:00',
    75000.0000,
    N'Cash deposit',
    'REF000004',
    NULL
),

-- 5. Online Transfer
(
    'TXN000000000005',
    3,
    3,
    3,
    5,
    1,
    '2026-01-14 16:30:00',
    15000.0000,
    N'Online fund transfer',
    'REF000005',
    'NEFT202601140001'
),

-- 6. Branch Deposit
(
    'TXN000000000006',
    4,
    1,
    3,
    1,
    1,
    '2026-01-15 10:00:00',
    100000.0000,
    N'Salary account deposit',
    'REF000006',
    NULL
),

-- 7. Failed ATM Withdrawal
(
    'TXN000000000007',
    5,
    2,
    4,
    2,
    1,
    '2026-01-16 18:45:00',
    200000.0000,
    N'ATM withdrawal failed due to insufficient balance',
    'REF000007',
    'ATM202601160001'
),

-- 8. Mobile Banking Payment
(
    'TXN000000000008',
    6,
    4,
    3,
    4,
    1,
    '2026-01-17 12:10:00',
    3500.0000,
    N'Mobile banking payment',
    'REF000008',
    'MOB202601170001'
);
GO