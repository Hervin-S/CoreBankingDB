USE CoreBankingDB;
GO

CREATE NONCLUSTERED INDEX IX_Account_Transaction_Account_Date
ON banking.Account_Transaction
(
    Account_ID,
    Transaction_Date DESC
);
GO