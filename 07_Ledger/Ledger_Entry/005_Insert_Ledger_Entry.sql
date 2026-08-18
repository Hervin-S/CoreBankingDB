/*
============================================================
File Name  : 005_Insert_Ledger_Entry.sql
Module     : Ledger
Table      : banking.Ledger_Entry
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO banking.Ledger_Entry
(
    Ledger_ID,
    Transaction_ID,
    Transaction_Entry_ID,
    Entry_Type,
    Amount,
    Balance_After_Entry,
    Entry_Date,
    Description
)
VALUES

-- Transaction 1: Deposit ₹50,000
(
    1,
    1,
    1,
    'C',
    50000.0000,
    50000.0000,
    '2026-01-10 09:30:00',
    N'Ledger credit for cash deposit'
),

-- Transaction 2: ATM Withdrawal ₹5,000
(
    1,
    2,
    2,
    'D',
    5000.0000,
    45000.0000,
    '2026-01-11 10:15:00',
    N'Ledger debit for ATM withdrawal'
),

-- Transaction 3: UPI Payment ₹2,500
(
    1,
    3,
    3,
    'D',
    2500.0000,
    42500.0000,
    '2026-01-12 14:20:00',
    N'Ledger debit for UPI payment'
),

-- Transaction 4: Rahul deposit ₹75,000
(
    3,
    4,
    4,
    'C',
    75000.0000,
    75000.0000,
    '2026-01-13 11:00:00',
    N'Ledger credit for cash deposit'
),

-- Transaction 5: Rahul transfer ₹15,000
(
    3,
    5,
    5,
    'D',
    15000.0000,
    60000.0000,
    '2026-01-14 16:30:00',
    N'Ledger debit for online transfer'
),

-- Transaction 6: Priya salary deposit ₹100,000
(
    4,
    6,
    6,
    'C',
    100000.0000,
    100000.0000,
    '2026-01-15 10:00:00',
    N'Ledger credit for salary deposit'
),

-- Transaction 8: Sneha mobile payment ₹3,500
(
    6,
    8,
    7,
    'D',
    3500.0000,
    91500.0000,
    '2026-01-17 12:10:00',
    N'Ledger debit for mobile banking payment'
);

GO