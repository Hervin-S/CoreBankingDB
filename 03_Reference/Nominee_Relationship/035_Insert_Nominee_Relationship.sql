/*
============================================================
File Name  : 035_Insert_Nominee_Relationship.sql
Module     : Reference
Table      : reference.Nominee_Relationship
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Nominee_Relationship
(
    Relationship_Code,
    Relationship_Name
)
VALUES
('SPOUSE',  N'Spouse'),
('PARENT',  N'Parent'),
('CHILD',   N'Child'),
('SIBLING', N'Sibling'),
('OTHER',   N'Other');
GO