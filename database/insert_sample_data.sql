
-- Insert Customers

INSERT INTO Customers (CustomerName, City) VALUES
('Rahul Sharma', 'Delhi'),
('Amit Verma', 'Mumbai'),
('Pooja Singh', 'Kolkata'),
('Neha Gupta', 'Bangalore');

-- Insert Meters

INSERT INTO Meters (CustomerId, MeterNumber, MeterType, InstallDate) VALUES
(1, 'MTR1001', 'Electricity', '2023-01-01'),
(2, 'MTR1002', 'Electricity', '2023-02-10'),
(3, 'MTR1003', 'Water', '2023-03-15'),
(4, 'MTR1004', 'Gas', '2023-04-20');



-- Insert Meter Readings

INSERT INTO MeterReadings (MeterId, ReadingValue, ReadingTime) VALUES
(1, 120, GETDATE()-5),
(1, 135, GETDATE()-4),
(1, 150, GETDATE()-3),
(2, 200, GETDATE()-2),
(2, 230, GETDATE()-1),
(3, 90, GETDATE()-3),
(3, 110, GETDATE()-1),
(4, 50, GETDATE()-2);



--Verify Data

SELECT 
c.CustomerName,
m.MeterNumber,
r.ReadingValue,
r.ReadingTime
FROM MeterReadings r
JOIN Meters m ON r.MeterId = m.MeterId
JOIN Customers c ON m.CustomerId = c.CustomerId
ORDER BY r.ReadingTime;