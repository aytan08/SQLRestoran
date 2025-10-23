CREATE DATABASE Restoran;
USE Restoran;
CREATE TABLE [Meals]
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
CREATE TABLE [Tables]
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    TableNumber INT NOT NULL
);
CREATE TABLE Orders
(
Id INT IDENTITY(1,1) PRIMARY KEY,
TableId INT NOT NULL,
MealId INT NOT NULL,
[Date] DATETIME NOT NULL DEFAULT GETDATE(),
FOREIGN KEY (TableId) REFERENCES [Tables](Id),
FOREIGN KEY (MealId) REFERENCES [Meals](Id),
);
INSERT INTO [Meals] ([Name],Price) VALUES
('Pizza', 12.50),
('Burger', 8.90),
('Pasta', 10.00),
('Salad', 6.50),
('Soup', 5.00);
INSERT INTO [Tables] (TableNumber) VALUES
(1), (2), (3), (4), (5);
INSERT INTO Orders (TableId, MealId, [Date]) VALUES
(1, 1, '2025-10-22 10:15:00'),
(1, 3, '2025-10-22 11:00:00'),
(2, 2, '2025-10-22 09:45:00'),
(2, 5, '2025-10-22 09:50:00'),
(3, 4, '2025-10-22 10:00:00'),
(4, 1, '2025-10-22 08:15:00'),
(4, 2, '2025-10-22 08:30:00'),
(5, 3, '2025-10-22 07:00:00');
--Bütün masalar və o masaya edilmiş sifariş sayı
SELECT t.TableNumber, COUNT(o.Id) AS OrderCount FROM [Tables] t
LEFT JOIN Orders o ON t.Id=o.TableId
GROUP BY t.TableNumber;
--Bütün yeməklər və o yeməyin sifariş sayı
SELECT m.[Name], COUNT(o.Id) AS OrderCount From Meals m
LEFT JOIN Orders o ON m.Id=o.MealId
GROUP BY m.[Name];
--Bütün sifariş dataları və yeməyin adı
SELECT o.Id, o.[Date], m.[Name] AS MealName From Orders o
JOIN Meals m ON o.MealId=m.Id;
--Bütün sifariş dataları, yeməyin adı və masanın nömrəsi
SELECT o.Id, o.[Date], m.[Name] AS MealName, t.TableNumber FROM Orders o
JOIN Meals m ON o.MealId=m.Id
JOIN [Tables] t ON o.TableId=t.Id;
--Hər masanın sifarişlərinin ümumi məbləği
SELECT t.TableNumber, SUM(m.Price) AS TotalAmount FROM Orders o
JOIN Meals m ON o.MealId=m.Id
JOIN [Tables] t ON o.TableId=t.Id
GROUP BY t.TableNumber;
--1-idli masaya verilmiş ilk və son sifariş arasındakı saat fərqi
SELECT DATEDIFF(HOUR, MAX ([Date]), MAX ([Date])) AS HoursDifference FROM Orders
WHERE TableId=1;
SELECT DATEDIFF(MINUTE, MIN([Date]), MAX([Date])) AS MinutesDifference FROM Orders
WHERE TableId = 1;
--Son 30 dəqiqədə verilmiş sifarişlər
SELECT * FROM Orders
WHERE [Date] >= DATEADD(MINUTE, -30, '2025-10-22 11:00:00');
--Heç sifariş verməmiş masalar
SELECT t.TableNumber FROM [Tables] t
LEFT JOIN Orders o ON t.Id = o.TableId
WHERE o.Id IS NULL;
DELETE FROM Orders WHERE TableId = 5;
SELECT t.TableNumber
FROM Tables t
LEFT JOIN Orders o ON t.Id = o.TableId
WHERE o.Id IS NULL;
--son 60 dəqiqədə heç sifariş verməmiş masalar
SELECT t.TableNumber FROM [Tables] t
LEFT JOIN Orders o ON t.Id=o.TableId AND o.[Date] >= DATEADD(MINUTE, -60, '2025-10-22 11:00:00')
WHERE o.Id IS NULL;
