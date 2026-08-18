/*
============================================================
File Name  : 005_Insert_Account_Holder.sql
Module     : Account
Table      : account.Account_Holder
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO account.Account_Holder
(
    Account_ID,
    Customer_ID,
    Holder_Role,
    Ownership_Percentage,
    Is_Primary_Holder
)
VALUES

-- Hervin → Savings Account
(
    1,
    1,
    'PRIMARY',
    100.00,
    1
),

-- Hervin → Current Account
(
    2,
    1,
    'PRIMARY',
    100.00,
    1
),

-- Rahul → Savings Account
(
    3,
    2,
    'PRIMARY',
    100.00,
    1
),

-- Priya → Salary Account
(
    4,
    3,
    'PRIMARY',
    100.00,
    1
),

-- Arun → Current Account
(
    5,
    4,
    'PRIMARY',
    100.00,
    1
),

-- Sneha → Savings Account
(
    6,
    5,
    'PRIMARY',
    100.00,
    1
);
GO