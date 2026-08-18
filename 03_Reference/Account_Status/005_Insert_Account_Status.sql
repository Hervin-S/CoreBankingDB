USE CoreBankingDB;
GO

INSERT INTO reference.Account_Status
(
    Status_Code,
    Status_Name,
    Description
)
VALUES
('ACT','Active','Account is active'),
('DOR','Dormant','No recent customer activity'),
('FRZ','Frozen','Temporarily frozen by bank'),
('BLK','Blocked','Blocked due to compliance'),
('CLS','Closed','Account permanently closed'),
('PND','Pending','Awaiting approval');
GO