USE CoreBankingDB;
GO

CREATE NONCLUSTERED INDEX IX_Account_Customer
ON account.Account
(
    Customer_ID
);
GO


CREATE NONCLUSTERED INDEX IX_Account_Status
ON account.Account
(
    Account_Status_ID
);
GO