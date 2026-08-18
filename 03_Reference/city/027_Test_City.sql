USE CoreBankingDB;
GO

SELECT

    ci.City_ID,

    ci.City_Code,

    ci.City_Name,

    st.State_Name,

    co.Country_Name

FROM reference.City ci

INNER JOIN reference.State st
ON ci.State_ID = st.State_ID

INNER JOIN reference.Country co
ON st.Country_ID = co.Country_ID

ORDER BY

co.Country_Name,

st.State_Name,

ci.Display_Order;
GO