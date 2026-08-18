USE CoreBankingDB;
GO

INSERT INTO reference.City
(
    State_ID,
    City_Code,
    City_Name,
    Display_Order
)
VALUES

(1,'CHE','Chennai',1),
(1,'CBE','Coimbatore',2),
(1,'MDU','Madurai',3),
(1,'TUT','Thoothukudi',4),

(2,'KOC','Kochi',5),
(2,'TVM','Thiruvananthapuram',6),

(3,'BLR','Bengaluru',7),
(3,'MYS','Mysuru',8),

(4,'VJA','Vijayawada',9),

(5,'HOU','Houston',10),

(6,'LAX','Los Angeles',11),

(7,'LON','London',12),

(8,'SGP','Singapore',13),

(9,'DXB','Dubai',14);
GO