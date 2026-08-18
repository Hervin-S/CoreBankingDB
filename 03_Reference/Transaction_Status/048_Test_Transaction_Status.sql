USE CoreBankingDB;
GO

SELECT
    Transaction_Status_ID,
    Transaction_Status_Code,
    Transaction_Status_Name,
    Description,
    Is_Final,
    Is_Active,
    Created_Date
FROM reference.Transaction_Status
ORDER BY Transaction_Status_ID;
GO