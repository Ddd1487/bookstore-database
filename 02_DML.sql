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
INSERT INTO Authors (FirstName,LastName) VALUES
	('SIMON', 'BLACKBURN'),
	('LEO','TOLSTOY'),
	('GEORGE','ORWELL'),
	('ALDOUS', 'HUXLEY'),
GO
INSERT INTO Stores (Address) VALUES
	( )