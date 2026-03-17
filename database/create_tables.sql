CREATE TABLE Customers (
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(100),
    City NVARCHAR(100)
);

CREATE TABLE Meters (
    MeterId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT,
    MeterNumber NVARCHAR(50),
    MeterType NVARCHAR(50),
    InstallDate DATETIME
);

CREATE TABLE MeterReadings (
    ReadingId INT IDENTITY(1,1) PRIMARY KEY,
    MeterId INT,
    ReadingValue DECIMAL(10,2),
    ReadingTime DATETIME
);