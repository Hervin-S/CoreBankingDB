/*
============================================================
File Name  : 002_Insert_Account_Type.sql
Module     : Reference
Table      : reference.Account_Type
Author     : Hervin
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Account_Type
(
    Account_Type_Code,
    Account_Type_Name,
    Description,
    Minimum_Balance,
    Interest_Rate
)
VALUES
('SAV', 'Savings', 'Regular Savings Account', 1000.00, 2.75),
('CUR', 'Current', 'Business Current Account', 10000.00, 0.00),
('SAL', 'Salary', 'Salary Account', 0.00, 2.50),
('FD',  'Fixed Deposit', 'Fixed Deposit Account', 5000.00, 6.80),
('RD',  'Recurring Deposit', 'Recurring Deposit Account', 500.00, 6.20),
('NRE', 'NRE', 'Non Resident External Account', 1000.00, 2.75),
('NRO', 'NRO', 'Non Resident Ordinary Account', 1000.00, 2.75);
GO