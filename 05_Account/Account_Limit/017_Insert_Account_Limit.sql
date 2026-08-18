/*
============================================================
File Name  : 017_Insert_Account_Limit.sql
Module     : Account
Table      : account.Account_Limit
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO account.Account_Limit
(
    Account_ID,
    Limit_Type,
    Limit_Amount,
    Daily_Limit,
    Monthly_Limit,
    Effective_From,
    Effective_To
)
VALUES

-- Account 1 - Savings
(
    1,
    'ATM_WITHDRAWAL',
    50000.0000,
    50000.0000,
    500000.0000,
    '2025-01-10',
    NULL
),
(
    1,
    'ONLINE_TRANSFER',
    200000.0000,
    200000.0000,
    2000000.0000,
    '2025-01-10',
    NULL
),
(
    1,
    'POS',
    100000.0000,
    100000.0000,
    1000000.0000,
    '2025-01-10',
    NULL
),

-- Account 2 - Current
(
    2,
    'ATM_WITHDRAWAL',
    100000.0000,
    100000.0000,
    2000000.0000,
    '2025-03-15',
    NULL
),
(
    2,
    'ONLINE_TRANSFER',
    1000000.0000,
    1000000.0000,
    10000000.0000,
    '2025-03-15',
    NULL
),

-- Account 3 - Savings
(
    3,
    'ATM_WITHDRAWAL',
    50000.0000,
    50000.0000,
    500000.0000,
    '2025-02-05',
    NULL
),
(
    3,
    'ONLINE_TRANSFER',
    200000.0000,
    200000.0000,
    2000000.0000,
    '2025-02-05',
    NULL
),

-- Account 4 - Salary
(
    4,
    'ATM_WITHDRAWAL',
    50000.0000,
    50000.0000,
    500000.0000,
    '2025-04-20',
    NULL
),
(
    4,
    'ONLINE_TRANSFER',
    200000.0000,
    200000.0000,
    2000000.0000,
    '2025-04-20',
    NULL
),

-- Account 5 - Current
(
    5,
    'ATM_WITHDRAWAL',
    100000.0000,
    100000.0000,
    2000000.0000,
    '2025-05-12',
    NULL
),
(
    5,
    'ONLINE_TRANSFER',
    1000000.0000,
    1000000.0000,
    10000000.0000,
    '2025-05-12',
    NULL
),

-- Account 6 - Savings
(
    6,
    'ATM_WITHDRAWAL',
    50000.0000,
    50000.0000,
    500000.0000,
    '2025-06-01',
    NULL
),
(
    6,
    'ONLINE_TRANSFER',
    200000.0000,
    200000.0000,
    2000000.0000,
    '2025-06-01',
    NULL
);

GO