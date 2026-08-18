USE CoreBankingDB;
GO

INSERT INTO reference.State
(
    Country_ID,
    State_Code,
    State_Name,
    Display_Order
)
VALUES
(1,'TN','Tamil Nadu',1),
(1,'KL','Kerala',2),
(1,'KA','Karnataka',3),
(1,'AP','Andhra Pradesh',4),

(2,'TX','Texas',5),
(2,'CA','California',6),

(3,'ENG','England',7),

(4,'SG','Singapore',8),

(5,'DXB','Dubai',9);
GO