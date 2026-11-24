-- I will try to populate the database from outside to inside, meaning i will populate the leafs first, 
-- which are not referenced by anything, and worky my way to the most important tables like Books
GO
INSERT INTO Cities (CityName) VALUES
	('Cluj-Napoca'), 
	('Bucharest'),
	('Timisoara'),
	('Iasi')
GO
-------------------------
GO
SELECT * FROM Stores
GO
SELECT * FROM Cities
GO
INSERT INTO Stores(StoreAddress,cityId) VALUES
	('Strada Émile Zola 1', 1),
	('Calea Mănăstur 2', 1),
	('Strada Alexandru Vaida Voievod 53-55', 1),
	('Calea Vitan 55-59', 2),
	('Str. Liviu Rebreanu 4', 2),
	('Strada Florimund Mercy 7', 3),
	('Strada Palas 7A', 4)
GO
SELECT * FROM Stores
GO
SELECT * FROM Employees
GO
INSERT INTO Employees(storeId,FirstName,LastName,Role,HireDate) VALUES
	(1,'Cătălina', 'Gheorghită', 'Manager','2022-03-18'),
	(2,'Filip', 'Hagiu', 'Worker', '2024-04-16'),
	(3,'Aurica','Surdu','Seller', '2018-09-27'),
	(4,'Sava','Tiron','Manager', '2026-05-03'),
	(7,'Remus','Teodorescu','Seller','2019-12-13')
GO
INSERT INTO Authors (FirstName,LastName) VALUES
	('SIMON', 'BLACKBURN'),
	('LEO','TOLSTOY'),
	('GEORGE','ORWELL'),
	('ALDOUS', 'HUXLEY')
GO
INSERT INTO Stores (Address) VALUES
	( )