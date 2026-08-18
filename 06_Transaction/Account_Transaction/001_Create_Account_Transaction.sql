USE CoreBankingDB;
GO

IF OBJECT_ID('banking.Account_Transaction', 'U') IS NOT NULL
BEGIN
    DROP TABLE banking.Account_Transaction;
END;
GO

CREATE TABLE banking.Account_Transaction
(
    Transaction_ID BIGINT IDENTITY(1,1) NOT NULL,

    Transaction_Number VARCHAR(30) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Transaction_Type_ID INT NOT NULL,

    Transaction_Status_ID INT NOT NULL,

    Transaction_Channel_ID INT NOT NULL,

    Currency_ID INT NOT NULL,

    Transaction_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Transaction_Date
        DEFAULT (SYSDATETIME()),

    Amount DECIMAL(19,4) NOT NULL,

    Description NVARCHAR(500) NULL,

    Reference_Number VARCHAR(50) NULL,

    External_Reference_Number VARCHAR(100) NULL,

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Transaction_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Account_Transaction
        PRIMARY KEY CLUSTERED(Transaction_ID),

    CONSTRAINT UQ_Account_Transaction_Number
        UNIQUE(Transaction_Number),

    CONSTRAINT FK_Account_Transaction_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    CONSTRAINT FK_Account_Transaction_Type
        FOREIGN KEY(Transaction_Type_ID)
        REFERENCES reference.Transaction_Type(Transaction_Type_ID),

    CONSTRAINT FK_Account_Transaction_Status
        FOREIGN KEY(Transaction_Status_ID)
        REFERENCES reference.Transaction_Status(Transaction_Status_ID),

    CONSTRAINT FK_Account_Transaction_Channel
        FOREIGN KEY(Transaction_Channel_ID)
        REFERENCES reference.Transaction_Channel(Transaction_Channel_ID),

    CONSTRAINT FK_Account_Transaction_Currency
        FOREIGN KEY(Currency_ID)
        REFERENCES reference.Currency(Currency_ID),

    CONSTRAINT CK_Account_Transaction_Amount
        CHECK(Amount > 0)
);
GO