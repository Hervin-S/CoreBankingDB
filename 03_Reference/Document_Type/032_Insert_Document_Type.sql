/*
============================================================
File Name  : 032_Insert_Document_Type.sql
Module     : Reference
Table      : reference.Document_Type
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Document_Type
(
    Document_Type_Code,
    Document_Type_Name,
    Description
)
VALUES
('PAN',  'PAN Card',       'Permanent Account Number card'),
('AADH', 'Aadhaar Card',   'Aadhaar identification document'),
('PASS', 'Passport',       'Indian passport'),
('DL',   'Driving License','Driving license'),
('VOTER','Voter ID',       'Election identification document');
GO