/*
============================================================
File Name  : 005_Insert_Transaction_Entry.sql
Module     : Transaction
Table      : banking.Transaction_Entry
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO banking.Transaction_Entry
(
    Transaction_ID,
    Account_ID,
    Entry_Type,
    Amount,
    Entry_Date,
    Description
)
VALUES

-- Transaction 1: Deposit
(
    1,
    1,
    'C',
    50000.0000,
    '2026-01-10 09:30:00',
    N'Credit for customer cash deposit'
),

-- Transaction 2: ATM Withdrawal
(
    2,
    1,
    'D',
    5000.0000,
    '2026-01-11 10:15:00',
    N'Debit for ATM withdrawal'
),

-- Transaction 3: UPI Payment
(
    3,
    1,
    'D',
    2500.0000,
    '2026-01-12 14:20:00',
    N'Debit for UPI payment'
),

-- Transaction 4: Deposit
(
    4,
    3,
    'C',
    75000.0000,
    '2026-01-13 11:00:00',
    N'Credit for cash deposit'
),

-- Transaction 5: Transfer
(
    5,
    3,
    'D',
    15000.0000,
    '2026-01-14 16:30:00',
    N'Debit for online transfer'
),

-- Transaction 6: Salary Deposit
(
    6,
    4,
    'C',
    100000.0000,
    '2026-01-15 10:00:00',
    N'Credit for salary deposit'
),

-- Transaction 7: Failed ATM Withdrawal
-- No accounting entry should normally be posted
-- because the transaction failed.
(
    8,
    6,
    'D',
    3500.0000,
    '2026-01-17 12:10:00',
    N'Debit for mobile banking payment'
);
GO