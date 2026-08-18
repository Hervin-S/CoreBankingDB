/*
============================================================
File Name  : 044_Insert_Transaction_Type.sql
Module     : Reference
Table      : reference.Transaction_Type
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Transaction_Type
(
    Transaction_Type_Code,
    Transaction_Type_Name,
    Description
)
VALUES
(
    'DEPOSIT',
    N'Deposit',
    N'Money deposited into an account'
),
(
    'WITHDRAWAL',
    N'Withdrawal',
    N'Money withdrawn from an account'
),
(
    'TRANSFER',
    N'Transfer',
    N'Money transferred between accounts'
),
(
    'PAYMENT',
    N'Payment',
    N'Payment made from an account'
),
(
    'PURCHASE',
    N'Purchase',
    N'Purchase transaction using an account'
),
(
    'REFUND',
    N'Refund',
    N'Refund credited back to an account'
),
(
    'INTEREST',
    N'Interest',
    N'Interest credited to an account'
),
(
    'FEE',
    N'Fee',
    N'Bank fee or service charge'
),
(
    'REVERSAL',
    N'Reversal',
    N'Reversal of a previous transaction'
);
GO