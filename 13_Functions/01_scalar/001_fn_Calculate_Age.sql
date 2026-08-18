USE CoreBankingDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_Calculate_Age
(
    @Date_Of_Birth DATE
)
RETURNS INT
AS
BEGIN

    DECLARE @Age INT;

    SET @Age =
        DATEDIFF(YEAR, @Date_Of_Birth, GETDATE());

    IF
    (
        DATEADD
        (
            YEAR,
            @Age,
            @Date_Of_Birth
        )
        > CAST(GETDATE() AS DATE)
    )
    BEGIN
        SET @Age = @Age - 1;
    END;

    RETURN @Age;

END;
GO