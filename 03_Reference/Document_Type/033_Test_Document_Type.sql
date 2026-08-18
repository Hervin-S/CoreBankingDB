USE CoreBankingDB;
GO

SELECT
    Document_Type_ID,
    Document_Type_Code,
    Document_Type_Name,
    Description,
    Is_Active,
    Created_Date
FROM reference.Document_Type
ORDER BY Document_Type_ID;
GO