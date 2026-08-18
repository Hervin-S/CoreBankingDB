USE CoreBankingDB;
GO

SELECT

    s.State_ID,

    s.State_Code,

    s.State_Name,

    c.Country_Name,

    s.Is_Active

FROM reference.State s

INNER JOIN reference.Country c
ON s.Country_ID = c.Country_ID

ORDER BY

c.Country_Name,

s.Display_Order;
GO