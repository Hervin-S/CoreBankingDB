USE CoreBankingDB;
GO

SELECT
    Risk_Level_ID,
    Risk_Level_Code,
    Risk_Level_Name,
    Description,
    Display_Order,
    Is_Active,
    Created_Date
FROM reference.Risk_Level
ORDER BY Display_Order;
GO