/*
============================================================
File Name  : 038_Insert_Employment_Type.sql
Module     : Reference
Table      : reference.Employment_Type
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Employment_Type
(
    Employment_Type_Code,
    Employment_Type_Name,
    Description
)
VALUES
('SAL',   N'Salaried',        N'Customer employed by an organization'),
('SELF',  N'Self Employed',   N'Customer operating their own business or profession'),
('BUS',   N'Business Owner',  N'Customer owning a business'),
('PROF',  N'Professional',    N'Customer working in a professional occupation'),
('STU',   N'Student',         N'Customer currently pursuing education'),
('RET',   N'Retired',         N'Retired customer'),
('HOM',   N'Homemaker',       N'Customer primarily managing household activities'),
('UNEMP', N'Unemployed',      N'Customer currently without employment'),
('OTHER', N'Other',           N'Other employment classification');
GO