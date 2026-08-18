/*
============================================================
File Name  : 002_Insert_Ledger.sql
Module     : Ledger
Table      : banking.Ledger
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO banking.Ledger
(
    Ledger_Number,
    Account_ID,
    Currency_ID,
    Opening_Balance,
    Current_Balance,
    Ledger_Date
)
VALUES
(
    'LEDGER000000001',
    1,
    1,
    0.0000,
    0.0000,
    '2026-01-01'
),
(
    'LEDGER000000002',
    2,
    1,
    0.0000,
    0.0000,
    '2026-01-01'
),
(
    'LEDGER000000003',
    3,
    1,
    0.0000,
    0.0000,
    '2026-01-01'
),
(
    'LEDGER000000004',
    4,
    1,
    0.0000,
    0.0000,
    '2026-01-01'
),
(
    'LEDGER000000005',
    5,
    1,
    0.0000,
    0.0000,
    '2026-01-01'
),
(
    'LEDGER000000006',
    6,
    1,
    0.0000,
    0.0000,
    '2026-01-01'
);
GO