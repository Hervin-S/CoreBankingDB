USE CoreBankingDB;
GO

CREATE NONCLUSTERED INDEX IX_Customer_Last_Name
ON customer.Customer
(
    Last_Name
);
GO

CREATE NONCLUSTERED INDEX IX_Customer_Name
ON customer.Customer
(
    Last_Name,
    First_Name
);
GO