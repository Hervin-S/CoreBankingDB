/*
============================================================
File Name  : 011_Insert_Account_Status_History.sql
Module     : Account
Table      : account.Account_Status_History
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO account.Account_Status_History
(
    Account_ID,
    Account_Status_ID,
    Status_Start_Date,
    Status_End_Date,
    Status_Reason,
    Changed_By
)
VALUES

-- Account 1
(
    1,
    6,
    '2025-01-10 09:00:00',
    '2025-01-10 09:15:00',
    N'Account creation initiated',
    N'SYSTEM'
),
(
    1,
    1,
    '2025-01-10 09:15:00',
    NULL,
    N'Account activated successfully',
    N'BRANCH_USER'
),

-- Account 2
(
    2,
    6,
    '2025-03-15 10:00:00',
    '2025-03-15 10:20:00',
    N'Account creation initiated',
    N'SYSTEM'
),
(
    2,
    1,
    '2025-03-15 10:20:00',
    NULL,
    N'Account activated successfully',
    N'BRANCH_USER'
),

-- Account 3
(
    3,
    6,
    '2025-02-05 11:00:00',
    '2025-02-05 11:30:00',
    N'Account creation initiated',
    N'SYSTEM'
),
(
    3,
    1,
    '2025-02-05 11:30:00',
    NULL,
    N'Account activated successfully',
    N'BRANCH_USER'
),

-- Account 4
(
    4,
    6,
    '2025-04-20 09:00:00',
    '2025-04-20 09:30:00',
    N'Account creation initiated',
    N'SYSTEM'
),
(
    4,
    1,
    '2025-04-20 09:30:00',
    NULL,
    N'Account activated successfully',
    N'BRANCH_USER'
),

-- Account 5
(
    5,
    6,
    '2025-05-12 10:00:00',
    '2025-05-12 10:30:00',
    N'Account creation initiated',
    N'SYSTEM'
),
(
    5,
    1,
    '2025-05-12 10:30:00',
    NULL,
    N'Account activated successfully',
    N'BRANCH_USER'
),

-- Account 6
(
    6,
    6,
    '2025-06-01 09:00:00',
    '2025-06-01 09:20:00',
    N'Account creation initiated',
    N'SYSTEM'
),
(
    6,
    1,
    '2025-06-01 09:20:00',
    NULL,
    N'Account activated successfully',
    N'BRANCH_USER'
);

GO