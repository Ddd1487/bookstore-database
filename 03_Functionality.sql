-- THis query will contain my 10 complex queries
GO
USE db_test13
GO

---------------------------------------------------------------------------------------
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
-- test 2 for req1
GO
SELECT *
FROM Authors a JOIN BookAuthors ba ON a.authorId = ba.authorId JOIN Books b ON b.bookid=ba.bookId JOIN Inventory i ON i.bookId = b.bookId
GO

-----------------------------------------------------------------------------------------------------
-- Requirement 2: Add more quantity in inventories in Cluj-Napoc
-- Description: Add 30 pieces to books which have less than 20 pieces in an inventory in Cluj-Napoca
UPDATE Inventory
SET BookQuantity = BookQuantity + 30
WHERE BookQuantity < 20 AND 
storeId IN
(SELECT s.storeId
FROM Stores s JOIN Cities c ON s.cityId = c.cityId
WHERE c.CityName = 'Cluj-Napoca')
-- test for req 2
GO
SELECT * FROM Inventory
GO
SELECT * FROM Books
GO
SELECT * FROM Stores
GO
SELECT * FROM Cities
GO
-- test 2 for req 2
GO
SELECT *
FROM Stores s JOIN Cities c ON s.cityId = c.cityId JOIN Inventory i ON i.storeId = s.storeId
GO

-----------------------------------------------------------------------------------------------------
-- Requirement 3: Show the average rating of each author
-- Description: Each author will get an average of their books average
GO
SELECT a.authorId, a.FirstName, a.lastName, AVG(r.Rating) as AverageRating
FROM Authors a LEFT JOIN BookAuthors ba ON a.authorId = ba.AuthorId LEFT JOIN Books b ON ba.bookId = b.bookId LEFT JOIN Reviews r ON r.bookId = b.bookId
GROUP BY a.authorId, a.FirstName, a.LastName
OrDER BY AverageRating DESC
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
-- test 2 for req 3
GO
SELECT *
FROM Authors a LEFT JOIN BookAuthors ba ON a.authorId = ba.AuthorId LEFT JOIN Books b ON ba.bookId = b.bookId LEFT JOIN Reviews r ON r.bookId = b.bookId
GO

-----------------------------------------------------------------------------
-- Requirement 4: Show the most popular store based on number of books purchases
-- Description: Group by nr of purchases in each store
GO
SELECT c.CityName,s.StoreId, s.StoreAddress, SUM(pl.Quantity) as NrOfBooksPurchased
FROM Cities c JOIN Stores s ON c.cityId = s.cityId JOIN Employees e ON s.storeId = e.storeId INNER JOIN Purchases p ON p.employeeId = e.employeeId JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId
GROUP BY s.storeId, s.StoreAddress, c.CityName
ORDER BY SUM(pl.Quantity) DESC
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
-- test 2 for req 5
GO
SELECT *
FROM Stores s JOIN Employees e ON s.storeId = e.storeId INNER JOIN Purchases p ON p.employeeId = e.employeeId JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId
GO

-------------------------------------------------------------------------------------------------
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
-- test 2 for req 5
GO
SELECT *
FROM Purchases p INNER JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId JOIN Books b ON b.bookId = pl.bookId
GO

----------------------------------------------------------------------------------------
-- Requirement 6: See in each inventory what populat books are out of stock
-- Description: Calculate which inventories have popular items (sold this year) with less than 50 pieces, order by urgency of least amount of pieces
SELECT i.inventoryId, b.Title, b.ISBN, i.BookQuantity as TotalQuantityAvailable
FROM Purchases p JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId JOIN Books b ON b.bookId = pl.bookId JOIN Inventory i ON i.bookId = b.bookId
WHERE p.OrderDate >= '2026-01-01' AND
i.BookQuantity < 50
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
-- test 2 for req 6
GO
SELECT *
FROM Purchases p JOIN PurchasesList pl ON p.purchasesId = pl.purchasesId JOIN Books b ON b.bookId = pl.bookId JOIN Inventory i ON i.bookId = b.bookId
Go

-----------------------------------------------------------------------------------------
-- Requirement 7: Which books have no reviews
-- Description: Show each book that has no review
SELECT b.bookId, b.Title, b.ISBN
FROM Books b
WHERE NOT EXISTS 
(SELECT r2.reviewId 
FROM Reviews r2 
WHERE r2.bookId = b.bookId)
-- test for req 7:
GO
SELECT * FROM Books
GO
SELECT * FROM Reviews
GO
-- test 2 for req 7
GO
SELECT *
FROM Books b LEFT JOIN Reviews r2 ON b.bookId = r2.bookId
GO

--------------------------------------------------------------------------
-- Requirement 8: Biggest fans of Leo Tolstoy
-- Description: Show which customers rated highest Leo Tolstoys works
SELECT TOP 3 c.UserName, c.FirstName, c.LastName, AVG(r.Rating) AS Rating
FROM Customers c JOIN Reviews r ON c.customerId = r.customerId JOIN Books b ON r.bookId = b.bookId JOIN BookAuthors ba ON ba.bookId = b.bookId JOIN Authors a ON a.authorId = ba.authorId
WHERE a.FirstName IN ('Leo') AND a.LastName = ('Tolstoy')
GROUP BY c.UserName, c.FirstName, c.LastName
ORDER BY AVG(r.Rating) DESC
-- test for req 8:
GO
SELECT * FROM Authors
GO
SELECT * FROM BookAuthors
GO
SELECT * FROM Books
GO
SELECT * FROM Reviews
GO
SELECT * FROM Customers
GO
-- test 2 for req 8
GO
SELECT *
FROM Customers c JOIN Reviews r ON c.customerId = r.customerId JOIN Books b ON r.bookId = b.bookId JOIN BookAuthors ba ON ba.bookId = b.bookId JOIN Authors a ON a.authorId = ba.authorId
GO

---------------------------------------------------------------------------------------
-- Requirement 9: Which stores have more orders than online orders
-- Description: Show each store with more orders than online orders
SELECT s.storeId, s.StoreAddress, COUNT(p.purchasesId) as NrOfPurchases
FROM Stores s JOIN Employees e ON s.storeId = e.storeId JOIN Purchases p ON p.employeeId = e.employeeId
GROUP BY s.storeId, s.StoreAddress
HAVING COUNT(p.purchasesId) > 
(SELECT COUNT(pn.purchasesId) 
FROM Purchases pn
WHERE pn.employeeId IS NULL)
ORDER BY NrOfPurchases DESC
-- test for req 9:
GO
SELECT * FROM Stores
GO
SELECT * FROM Employees
GO
SELECT * FROM Purchases
GO
-- test 2 for req 9
GO
SELECT *
FROM Purchases p LEFT JOIN Employees e ON p.employeeId = e.employeeId LEFT JOIN Stores s ON s.storeId = e.storeId
GO

---------------------------------------------------------------------------------------
-- Requirement 10: Highest paying customers who havent left a text review yet
-- Description: Select the 3 highest paying customers who reviewed but left no text
SELECT TOP 3 c.customerId,c.UserName, c.FirstName, c.LastName, SUM(pl.Quantity) AS BooksBought
FROM Customers c JOIN Purchases p ON c.customerId = p.customerId JOIN PurchasesList pl ON pl.purchasesId = p.purchasesId
WHERE c.customerId NOT IN
(SELECT r.customerId
FROM Reviews r
WHERE r.ReviewText IS NOT NULL)
GROUP BY c.UserName, c.FirstName, c.LastName, c.customerId
ORDER BY BooksBought DESC
-- test for req 10
GO
SELECT * FROM Customers
GO
SELECT * FROM Reviews
GO
SELECT * FROM PurchasesList
GO
SELECT * FROM Purchases
GO
-- test 2 for req 10
GO
SELECT *
FROM Customers c JOIN Purchases p ON c.customerId = p.customerId JOIN PurchasesList pl ON pl.purchasesId = p.purchasesId RIGHT JOIN Books b ON b.bookId = pl.bookId
GO