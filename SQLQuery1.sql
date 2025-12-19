CREATE DATABASE Market
USE Market
CREATE TABLE Products
(
Id INT, 
[Name] VARCHAR (20),
Price DECIMAL (10,2)
)
ALTER TABLE Products ADD Brand VARCHAR (20)
INSERT INTO Products (Id,[Name],Price,Brand)
VALUES 
(1,'Sugar',2.90,'Lore'),
(2,'Meat',17.00,'Lore'),
(3,'Bread',0.79,'Lore'),
(4,'Milk',2.53,'Lore'),
(5,'Cheese',5.45,'Lore'),
(6,'Apple',2.90,'Lore'),
(7,'Banana',1.67,'Lore'),
(8,'Flour',5.40,'Lore'),
(9,'Jam',2,'Lore'),
(10,'Popcorn',1.50,'Lore'),
(11,'Eggs',2,'Lore'),
(12,'Cereal',2.30,'Lore')
SELECT * FROM Products 
DELETE FROM Products WHERE id=1
DELETE FROM Products WHERE id=6
UPDATE Products SET Price = 20.00 WHERE Id = 2
UPDATE Products SET [Name] = 'ChEggs' WHERE Id = 11
SELECT * FROM Products WHERE Price < (SELECT AVG(Price) FROM Products)
SELECT * FROM Products WHERE Price > 10
UPDATE Products SET Brand = 'LoreDoler' WHERE Id IN (2,3,6)
SELECT CONCAT([Name], ' - ', Brand) AS ProductInfo FROM Products WHERE LEN(Brand) > 5;


--------------------------------------------------------------------------------------------------------------


--Task 2

CREATE TABLE Employee
(
Id INT PRIMARY KEY IDENTITY,
[Fullname] NVARCHAR (255) NOT NULL,
Age INT CHECK  (Age > 0) NOT NULL,
Email NVARCHAR (30)		UNIQUE NOT NULL,
Salary DECIMAL (10,2) CHECK (Salary BETWEEN 300 AND 2000) NOT NULL
)
INSERT INTO Employee([Fullname], Age, Email, Salary)
VALUES 
('Nicat Veliyev',37,'nicat0012@gmail.com', 1210.92),
('Alikram Aliyev',31,'Alkramaliyev2@gmail.com', 1110.92),
('Kamal Osmanli',24,'kama2112@gmail.com', 1990.92),
('Vaqif Piriyev',32,'vaqa321@gmail.com', 710.32),
('Elnur Eyyubov',21,'elnr6942@gmail.com', 910.54),
('Kamil Nebiyev',18,'Nabiyevkama23@gmail.com', 1240.87)
SELECT * FROM Employee
UPDATE Employee SET Salary = 1234.25 WHERE Email = 'elnr6942@gmail.com';
UPDATE Employee SET AGE = 32 WHERE [Fullname] = 'Alikram Aliyev';
DELETE FROM Employee WHERE Email = 'nicat0012@gmail.com';
DELETE FROM Employee WHERE Salary = 1240.87


