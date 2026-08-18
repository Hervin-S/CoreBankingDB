/*
============================================================
File Name  : 041_Insert_Risk_Level.sql
Module     : Reference
Table      : reference.Risk_Level
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Risk_Level
(
    Risk_Level_Code,
    Risk_Level_Name,
    Description,
    Display_Order
)
VALUES
('LOW',    N'Low',    N'Low customer risk classification',    1),
('MEDIUM', N'Medium', N'Medium customer risk classification', 2),
('HIGH',   N'High',   N'High customer risk classification',   3);
GO