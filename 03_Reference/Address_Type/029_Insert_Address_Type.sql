/*
============================================================
File Name  : 029_Insert_Address_Type.sql
Module     : Reference
Table      : reference.Address_Type
Description: Inserts standard customer address types.
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Address_Type
(
    Address_Type_Code,
    Address_Type_Name,
    Description,
    Display_Order
)
VALUES
('PERM', 'Permanent', 'Customer permanent residential address', 1),
('COMM', 'Communication', 'Address used for customer communication', 2),
('OFF',  'Office', 'Customer workplace or office address', 3),
('MAIL', 'Mailing', 'Address used for physical correspondence', 4);
GO