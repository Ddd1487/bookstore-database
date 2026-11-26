-- THis query will contain my 10 complex queries

USE db_test2
-- Requirement 1: Select authors who have less than 100 books in each inventory
-- Description: For each author, calculate which have less than 100 books in total across inventories
GO
SELECT a.authorId, a.FirstName, a.LastName, SUM(i.BookQuantity) AS TotalBooks
FROM Authors a JOIN BookAuthors ba ON a.authorId = ba.authorId JOIN Books b ON b.bookid=ba.bookId JOIN Inventory i ON i.bookId = b.bookId
GROUP BY a.authorID, a.FirstName, a.LastName
HAVING SUM(i.BookQuantity) < 100

-- test for req1
GO
SELECT * FROM Authors
GO
SELECT * FROM BookAuthors
GO
SELECT * FROM Books
GO
SELECT * FROM Inventory
GO
-- Requirement 2: How many customers are in each city
-- Description: Calculate how many customers does each city have
GO
SELECT c.cityId, c.CityName, COUNT(DISTINCT p.customerId) as NrOfCustomers
FROM Cities c LEFT JOIN Stores s ON c.cityId = s.cityId LEFT JOIN Employees e ON s.storeId = e.storeId LEFT JOIN Purchases p ON p.employeeId = e.employeeId
GROUP BY c.cityId, c.CityName
-- note: i need a few more orders in the same city by the same customers to test DISTINCT, i will add them later
-- test for req 2
GO
SELECT * FROM Cities
GO
SELECT * FROM Stores
GO
SELECT * FROM Employees
GO
SELECT * FROM Purchases
GO
-- Requirement 3: Show the average rating of each author
-- Description: Each author will get an average of their books average
GO
SELECT a.authorId, a.FirstName, a.lastName, AVG(r.Rating) as AverageRating
FROM Authors a JOIN BookAuthors ba ON a.authorId = ba.AuthorId JOIN Books b ON ba.bookId = b.bookId JOIN Reviews r ON r.bookId = b.bookId
GROUP BY a.authorId, a.FirstName, a.LastName
-- test for req 3
GO
SELECT * FROM Authors
GO
SELECT * FROM BookAuthors
GO
SELECT * FROM Books
GO
SELECT * FROM Reviews
GO
-- Requirement 4: Show the most popular store based on number of books purchases
-- Description: Group by nr of purchases in each store
GO
SELECT s.StoreId, s.StoreAddress, SUM(pl.Quantity) as NrOfBooksPurchased
FROM Stores s JOIN Employees e ON s.storeId = e.storeId INNER JOIN Purchases p ON p.employeeId = e.employeeId JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId
GROUP BY s.storeId, s.StoreAddress
ORDER BY SUM(pl.Quantity)
-- test for req 4
GO
SELECT * FROM Stores
GO
SELECT * FROM Employees
GO
SELECT * FROM Purchases
GO
SELECT * FROM PurchasesList
GO
-- Requirement 5: Whats the average cost of on order
-- Description: Calculate the average cost on order based on the books purchased and their price
GO
SELECT p.purchasesId, AVG(b.Price) AS AverageOrderCost
FROM Purchases p INNER JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId JOIN Books b ON b.bookId = pl.bookId
GROUP BY p.purchasesId
-- test for req5
GO
SELECT * FROM Purchases
GO
SELECT * FROM PurchasesList
GO
SELECT * FROM Books
GO
-- Requirement 6: See in each inventory what populat books are out of stock
-- Description: Calculate which inventories have popular items (sold this year) with less than 50 pieces, order by urgency of least amount of pieces
SELECT i.inventoryId, b.Title, b.ISBN, i.BookQuantity
FROM Purchases p JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId JOIN Books b ON b.bookId = pl.bookId JOIN Inventory i ON i.bookId = b.bookId
WHERE i.BookQuantity < 50 AND p.OrderDate >= '2026-01-01'
ORDER BY i.BookQuantity
-- test for req 6
GO
SELECT * FROM Purchases
GO
SELECT * FROM PurchasesList
GO
SELECT * FROM Books
GO
SELECT * FROM Inventory
GO
-- Requirement 7: 
-- Description: 
 

-- Requirement 8: Top 3 most popular books
-- Description: 

-- Requirement 9: Which stores have more orders than online orders
-- Description: Show each store with more orders than online orders


-- Requirement 10: 
-- Description: 
