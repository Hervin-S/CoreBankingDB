/*
============================================================
File Name  : 050_Insert_Transaction_Channel.sql
Module     : Reference
Table      : reference.Transaction_Channel
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Transaction_Channel
(
    Transaction_Channel_Code,
    Transaction_Channel_Name,
    Description
)
VALUES
(
    'BRANCH',
    N'Branch',
    N'Transaction initiated through a bank branch'
),
(
    'ATM',
    N'ATM',
    N'Transaction initiated through an ATM'
),
(
    'UPI',
    N'UPI',
    N'Transaction initiated through UPI'
),
(
    'MOBILE',
    N'Mobile Banking',
    N'Transaction initiated through mobile banking'
),
(
    'INTERNET',
    N'Internet Banking',
    N'Transaction initiated through internet banking'
),
(
    'POS',
    N'POS',
    N'Point of sale transaction'
),
(
    'NEFT',
    N'NEFT',
    N'National Electronic Funds Transfer'
),
(
    'RTGS',
    N'RTGS',
    N'Real Time Gross Settlement'
),
(
    'IMPS',
    N'IMPS',
    N'Immediate Payment Service'
),
(
    'SYSTEM',
    N'System',
    N'Automatically generated system transaction'
);
GO