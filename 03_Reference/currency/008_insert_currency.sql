USE CoreBankingDB;
GO

INSERT INTO reference.Currency
(
    Currency_Code,
    Currency_Name,
    Currency_Symbol,
    ISO_Numeric_Code,
    Decimal_Places
)
VALUES
('INR','Indian Rupee','₹',356,2),
('USD','US Dollar','$',840,2),
('EUR','Euro','€',978,2),
('GBP','British Pound','£',826,2),
('JPY','Japanese Yen','¥',392,0),
('AED','UAE Dirham','د.إ',784,2);
GO