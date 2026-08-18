USE CoreBankingDB;
GO

INSERT INTO reference.Customer_Type
(
    Customer_Type_Code,
    Customer_Type_Name,
    Description,
    Display_Order
)
VALUES
('IND','Individual','Personal Banking Customer',1),

('CORP','Corporate','Registered Business Customer',2),

('INST','Institution','Educational or Private Institution',3),

('GOV','Government','Government Department',4),

('BANK','Bank','Other Banking Institution',5);
GO