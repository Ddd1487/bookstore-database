--- This sql query will make my database
--- I intend to make each change line by line,
--- for ease of understanding
GO
--CREATE DATABASE db_test7
GO
--USE db_test7
GO
CREATE TABLE Books (
	 bookId int identity(1,1) primary key,
	 Title varchar(100) not null,
	 ISBN varchar(13) not null,
	 Author varchar(100) not null,
	 Publisher varchar (100) not null,
	 PublicationYear INT not null,
	 Price DECIMAL(10,2) not null
)

GO
SELECT * FROM Books

GO
CREATE TABLE Cities (
	cityId int identity(1,1) primary key,
	CityName varchar(100) not null
)

GO
SELECT * FROM Cities

GO
CREATE TABLE Stores (
	storeId int identity(1,1) primary key,
	StoreAddress varchar (100) not null,
	StoreCity varchar (100) not null
)

GO
SELECT * FROM Stores

GO
CREATE TABLE Inventory (
	inventoryId int identity(1,1) primary key,
	BookName varchar (100) not null,
	BookQuantity INT not null
)

GO
SELECT * FROM Inventory

GO
CREATE TABLE Customers (
	customerId int identity(1,1) primary key,
	FirstName varchar (100) not null,
	LastName varchar (100) not null,
	UserName varchar (100) not null,
	RegistrationDate INT not null
)

GO 
SELECT * FROM Customers

GO
CREATE TABLE Purchases (
	purchasesId int identity(1,1) primary key,
	CustomerName varchar (100) not null,
	QuantityBought INT not null,
	OrderDate INT not null
)

GO 
SELECT * FROM Purchases

GO
CREATE TABLE Lending (
	lendingId int identity(1,1) primary key,
	LenderName varchar (100) not null,
	BookName varchar (100) not null,
	CheckoutDate INT not null,
	DueDate INT not null
)

GO 
SELECT * FROM Lending

--------------------------------------------------
-- CLEANUP AUTHORS
GO
CREATE TABLE Authors (
	authorId int identity(1,1) primary key,
	FirstName nvarchar(100) not null,
	LastName nvarchar(100) not null
)
GO
CREATE TABLE BookAuthors (
	bookAuthorsId int identity(1,1) primary key,
	authorId INT NOT NULL,
	bookId INT NOT NULL,
	CONSTRAINT foreignKeyBook FOREIGN KEY (bookId) REFERENCES Books(bookId),
	CONSTRAINT primaryKeyBook FOREIGN KEY (authorId) REFERENCES Authors
)
GO
SELECT * FROM Authors
GO
SELECT * FROM BookAuthors
GO
DROP TABLE BookAuthors
GO
CREATE TABLE BookAuthors (
	authorId INT NOT NULL,
	bookId INT NOT NULL,
	CONSTRAINT compositePrimaryKey PRIMARY KEY (bookId,authorId),
	CONSTRAINT foreignKeyAuthor FOREIGN KEY (authorId) REFERENCES Authors(authorId),
	CONSTRAINT foreignKeyBook FOREIGN KEY (bookId) REFERENCES Books(bookId)
)
GO
SELECT * FROM BookAuthors
GO
ALTER TABLE Books DROP COLUMN Author

------------------------------------------
-- CLEANUP INVENTORY
GO
SELECT * FROM Inventory
GO
ALTER TABLE Inventory DROP COLUMN BookName
GO
ALTER TABLE Inventory ADD bookId INT NOT NULL
GO
ALTER TABLE Inventory ADD CONSTRAINT foreignInventoryBook FOREIGN KEY (bookId) REFERENCES Books(bookId)
-- CONNECT INVENTORY TO STORE, STORE TO CITY
GO
ALTER TABLE Inventory ADD storeId INT NOT NULL
GO
ALTER TABLE Inventory ADD CONSTRAINT foreignInventoryStore FOREIGN KEY (storeId) REFERENCES Stores(storeId)
GO
SELECT * FROM Stores
GO
ALTER TABLE Stores DROP COLUMN StoreCity
GO
ALTER TABLE Stores ADD cityId INT NOT NULL
GO
ALTER TABLE Stores ADD CONSTRAINT foreignStoreCity FOREIGN KEY (cityId) REFERENCES Cities(cityId)
GO
ALTER TABLE Inventory ADD CONSTRAINT uniqueBookStore UNIQUE (bookId,storeId)

-------------------------------------------------
-- CONNECT PURCHASES
GO 
SELECT * FROM Purchases
GO
ALTER TABLE Purchases DROP COLUMN CustomerName
GO
ALTER TABLE Purchases ADD customerId INT NOT NULL
GO
ALTER TABLE Purchases ADD CONSTRAINT foreignPurchasesCustomer FOREIGN KEY (customerId) REFERENCES Customers(customerId)
-- MAKE ANTOHER TABLE TO TRACK WHAT WAS BOUGHT FROM WHO
GO
CREATE TABLE PurchasesList (
	 purchasesListId int identity(1,1) primary key,
	 purchasesId INT NOT NULL,
	 bookId INT NOT NULL,
	 Quantity INT NOT NULL,
	 Price INT NOT NULL
)
GO
SELECT * FROM PurchasesList
GO
ALTER TABLE PurchasesList ADD CONSTRAINT foreignPurchasesListPurchases FOREIGN KEY (purchasesId) REFERENCES Purchases(purchasesId)
GO
ALTER TABLE PurchasesList ADD CONSTRAINT foreignPurchasesListBook FOREIGN KEY (bookId) REFERENCES Books(bookId)
GO
DROP TABLE Lending
---------------------------------------------------
-- ADD 2 MORE USEFUL TABLES, EMPLOYEES AND REVIEWS.
GO
CREATE TABLE Reviews (
	 reviewId int identity(1,1) primary key,
	 bookId INT NOT NULL,
	 customerId INT NOT NULL,
	 reviewText nvarchar (400) not null
)
GO
SELECT * FROM Reviews
GO
ALTER TABLE Reviews ADD CONSTRAINT foreignReviewsBooks FOREIGN KEY (bookId) REFERENCES Books(bookId)
GO
ALTER TABLE Reviews ADD CONSTRAINT foreignReviewsCustomers FOREIGN KEY (customerId) REFERENCES Customers(customerId)
GO
ALTER TABLE Reviews ADD CONSTRAINT uniqueBooksCustomers UNIQUE (bookId,customerId)
GO
ALTER TABLE Reviews ADD Rating INT NOT NULL
GO
ALTER TABLE Reviews ADD ReviewDate INT NOT NULL

GO
CREATE TABLE Employees (
	 employeeId int identity(1,1) primary key,
	 storeId INT NOT NULL,
	 FirstName nvarchar (100) not null,
	 LastName nvarchar (100) not null,
	 HireDate INT NOT NULL,
	 Role varchar (100) not null
)
GO
SELECT * FROM Employees
GO
ALTER TABLE Employees ADD CONSTRAINT foreignEmployeesStores FOREIGN KEY (storeId) REFERENCES Stores(storeId)

GO
SELECT * FROM Purchases
GO
ALTER TABLE Purchases ADD employeeId INT
GO
ALTER TABLE Purchases ADD CONSTRAINT foreignPurchasesEmployees FOREIGN KEY (employeeId) REFERENCES Employees(employeeId)

---------------------------------------------------------
-- I WILL LOOK AT MY CURRENT SETUP AND MAKE SOME CLEANUP CHANGES

-- im calculating quantity bought twice, lets remove one
GO
ALTER TABLE Purchases DROP COLUMN QuantityBought
GO
SELECT * FROM Purchases
-- im also storing price on both books and purchaseslist, i will remove one
GO
ALTER TABLE PurchasesList DROP COLUMN Price
GO
SELECT * FROM PurchasesList
----------------------------------------------------------
-- make checks for every column where needed
GO
ALTER TABLE Books ADD CONSTRAINT checkBookPrice CHECK (Price > 0)
GO
ALTER TABLE Books ADD CONSTRAINT checkBookPubYear CHECK (PublicationYear BETWEEN -10000 AND 2100)
GO
ALTER TABLE Books ADD CONSTRAINT uniqueBooksISBN UNIQUE (ISBN)

GO
SELECT * FROM Authors
GO
ALTER TABLE Authors DROP COLUMN FirstName
GO
ALTER TABLE Authors DROP COLUMN LastName
GO
ALTER TABLE Authors ADD FirstName nvarchar(100)
GO
ALTER TABLE Authors ADD LastName nvarchar(100)

GO
ALTER TABLE Inventory ADD CONSTRAINT checkInventoryBookQuantity CHECK (BookQuantity >= 0)

GO
ALTER TABLE Employees DROP COLUMN HireDate
GO
ALTER TABLE Employees ADD HireDate DATE
GO
ALTER TABLE Employees DROP COLUMN HireDate
GO
ALTER TABLE Employees ADD HireDate DATE NOT NULL

GO
ALTER TABLE Reviews DROP COLUMN ReviewDate
GO
ALTER TABLE Reviews ADD ReviewDate DATE NOT NULL
GO
ALTER TABLE Reviews DROP COLUMN Rating
GO
ALTER TABLE Reviews ADD Rating DECIMAL(10,1) not null
GO
ALTER TABLE Reviews ADD CONSTRAINT checkReviewsRating CHECK (Rating BETWEEN 1 AND 10)
GO
ALTER TABLE Reviews DROP COLUMN reviewText
GO
ALTER TABLE Reviews ADD ReviewText nvarchar (400)

GO
ALTER TABLE Customers DROP COLUMN RegistrationDate
GO
ALTER TABLE Customers ADD RegistrationDate DATE NOT NULL
GO
ALTER TABLE Customers ADD CONSTRAINT uniqueCustomersUserName UNIQUE (UserName)

GO
ALTER TABLE Purchases DROP COLUMN OrderDate
GO
ALTER TABLE Purchases ADD OrderDate DATE NOT NULL

GO
ALTER TABLE PurchasesList ADD CONSTRAINT checkPurchasesListQuantity CHECK (Quantity > 0)