USE CoreBankingDB;
GO

INSERT INTO reference.KYC_Status
(
    KYC_Status_Code,
    KYC_Status_Name,
    Description,
    Display_Order
)
VALUES
('PEND','Pending','Verification Pending',1),

('VER','Verified','KYC Successfully Verified',2),

('REJ','Rejected','Verification Rejected',3),

('EXP','Expired','KYC Expired',4),

('BLK','Blocked','KYC Blocked',5);
GO