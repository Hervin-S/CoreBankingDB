USE CoreBankingDB;
GO

SELECT
    Transaction_Channel_ID,
    Transaction_Channel_Code,
    Transaction_Channel_Name,
    Description,
    Is_Active,
    Created_Date
FROM reference.Transaction_Channel
ORDER BY Transaction_Channel_ID;
GO