DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Orders;
CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY AUTOINCREMENT ,
    Name VARCHAR(100) NOT NULL,
    City VARCHAR(100)
);

CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerID INT,
    OrderTotal INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
INSERT INTO Customers (Name, City)
VALUES
('Ali Khan', 'Karachi'),
('Sara Ahmed', 'Lahore'),
('Usman Tariq', 'Karachi');
INSERT INTO Orders (CustomerID, OrderTotal)
VALUES
(1, 15000),
(1, 10000),
(2, 5000),
(3, 80000),
(3, 40000);
SELECT 
    c.Name,
    SUM(o.OrderTotal) AS TotalSpend,
    CASE
        WHEN SUM(o.OrderTotal) > 100000 THEN 'VIP'
        ELSE 'Regular'
    END AS CustomerType
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE c.City = 'Karachi'
GROUP BY c.CustomerID, c.Name
HAVING SUM(o.OrderTotal) > 20000
ORDER BY TotalSpend DESC;