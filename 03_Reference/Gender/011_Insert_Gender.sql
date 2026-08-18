USE CoreBankingDB;
GO

INSERT INTO reference.Gender
(
    Gender_Code,
    Gender_Name,
    Display_Order
)
VALUES
('M','Male',1),
('F','Female',2),
('O','Other',3);
GO