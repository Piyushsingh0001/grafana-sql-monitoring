CREATE PROCEDURE InsertRandomMeterReading
AS
BEGIN
    DECLARE @MeterId INT
    DECLARE @ReadingValue DECIMAL(10,2)

    SELECT TOP 1 @MeterId = MeterId
    FROM Meters
    ORDER BY NEWID()

    SET @ReadingValue = RAND()*100 + 50

    INSERT INTO MeterReadings (MeterId, ReadingValue, ReadingTime)
    VALUES (@MeterId, @ReadingValue, GETDATE())
END