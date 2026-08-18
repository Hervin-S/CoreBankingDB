USE CoreBankingDB;
GO

SELECT
    Transaction_Type_ID,
    Transaction_Type_Code,
    Transaction_Type_Name,
    Description,
    Is_Active,
    Created_Date
FROM reference.Transaction_Type
ORDER BY Transaction_Type_ID;
GO