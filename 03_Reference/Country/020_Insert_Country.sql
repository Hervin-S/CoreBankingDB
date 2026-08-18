USE CoreBankingDB;
GO

INSERT INTO reference.Country
(
    Country_Code,
    Country_Name,
    ISO_Code,
    Display_Order
)
VALUES
('IND','India','IN',1),
('USA','United States','US',2),
('GBR','United Kingdom','GB',3),
('SGP','Singapore','SG',4),
('ARE','United Arab Emirates','AE',5);
GO