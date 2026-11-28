-- I will try to populate the database from outside to inside, meaning i will populate the leafs first, 
-- which are not referenced by anything, and worky my way to the most important tables like Books
USE db_test2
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
SELECT * FROM Books
GO
INSERT INTO Books (Title, ISBN, Publisher, PublicationYear,Price) VALUES
	('Philosophers','9780241656822','DK',2024,84.50),
	('The Death of Ivan Ilyich','9780241251768','Penguin Classics',2016,28.00),
	('1984','9780451524935','Signet Classics',2023,20.00),
	('Offseason','9781837587605','Lonely Planet',2026,100.00)
GO
SELECT * FROM Authors
GO
SELECT * FROM Books
GO
INSERT INTO Authors (FirstName, LastName) VALUES
	('Simon','Blackburn'),
	('Leo','Tolstoy'),
	('George','Orwell'),
	('Paul','Bloomfield'),
	('Sarah','Baxter')
GO
SELECT * FROM Authors
GO
SELECT * FROM Books
GO
SELECT * FROM BookAuthors
GO
INSERT INTO BookAuthors (authorId, bookId) VALUES
	(1,1),
	(2,2),
	(3,3),
	(4,4),
	(5,4)
GO
SELECT * FROM Customers
GO
INSERT INTO Customers(FirstName,LastName,UserName,RegistrationDate) VALUES
	('Stefănel','Muresan','Sagell','2026-04-05'),
	('Tamara','Roman','Hiseespeark','2025-01-18'),
	('Timotei','Ardeleanu','Minat1944','2020-11-23')
GO
SELECT * FROM Reviews
GO
SELECT * FROM Customers
GO
SELECT * FROM Books
GO
INSERT INTO Reviews(bookId,customerId,ReviewDate,Rating,ReviewText) VALUES
	(4,2,'2025-10-17',6.8,'Avoid the peak season crush and travel more sustainably with Offseason, the perfect gift for the adventurer in your life who wishes to see a different side to our planet.'),
	(3,1,'2026-05-29',9.5,'In short, 1984 is a tense and meaningful novel that warns about how easily freedom can disappear under absolute control. It remains incredibly relevant today and offers a strong message about the importance of truth. I recommend it to anyone who enjoys dystopian fiction or wants a deeper look at how power can shape society'),
	(2,3,'2020-12-12',2.0,'A carefree Russian official has what seems to be a trivial accident...'),
	(2,1,'2024-07-30',8.3,'This illustrated guide is ideal for those interested in philosophy, politics, history, and literature or who would like to broaden their general understanding of philosophy and the lives of philosophers.')
GO
SELECT * FROM Inventory
GO
SELECT * FROM Books
GO
SELECT * FROM Stores
GO
INSERT INTO Inventory(bookId,storeId,BookQuantity) VALUES
	(1,6,89),
	(2,1,1089),
	(3,1,0),
	(4,2,14),
	(4,5,67),
	(3,4,19)
GO
SELECT * FROM Purchases
GO
SELECT * FROM Customers
GO
SELECT * FROM Employees
GO
INSERT INTO Purchases(customerId,employeeId,OrderDate) VALUES
	(3,4,'2026-11-13'),
	(1,NULL,'2025-01-03'),
	(2,1,'2020-09-24'),
	(3,NULL,'2021-06-13')
GO
SELECT * FROM PurchasesList
GO
SELECT * FROM Purchases
GO
SELECT * FROM Books
GO
INSERT INTO PurchasesList(purchasesId,bookId,Quantity) VALUES
	(1,3,12),
	(1,2,98),
	(2,1,1),
	(2,4,3),
	(3,1,2),
	(4,4,1)
GO
SELECT * FROM Books
GO
SELECT * FROM BookAuthors
GO
SELECT * FROM Authors
GO
SELECT * FROM Reviews
GO
SELECT * FROM Customers
GO
SELECT * FROM Purchases
GO
SELECT * FROM PurchasesList
GO
SELECT * FROM Employees
GO
SELECT * FROM Inventory
GO
SELECT * FROM Stores
GO
SELECT * FROM Cities
GO