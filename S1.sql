CREATE DATABASE retail_db;
USE retail_db;
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Gender VARCHAR(10),
    City VARCHAR(30),
    JoinDate DATE
);
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2)
);
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    ShipDate DATE,
    OrderStatus VARCHAR(20),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);
CREATE TABLE OrderDetails (
    DetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT,
    Price DECIMAL(10,2),
    Discount DECIMAL(5,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
INSERT INTO Customers (ID,Name,Gender,City,JoinDate) VALUES
('1','Amit Sharma','Male','Mumbai','2023-02-10'),
('2','Priya Singh','Female','Delhi','2024-01-05'),
('3','Rahul Patel','Male','Mumbai','2022-11-20'),
('4','Sneha Rao','Female','Pune','2023-06-12'),
('5','Rakesh Kumar','Male','Bengaluru','2024-03-22'),
('6','Anjali Mehta','Female','Chennai','2021-09-30'),
('7','Vikram Desai','Male','Ahmedabad','2024-07-01'),
('8','Kavita Joshi','Female','Mumbai','2023-12-15');
SELECT * FROM CUSTOMERS;
INSERT INTO Products (Name,Category,UnitPrice) VALUES
('Wireless Mouse','Accessories',499.00),
('Bluetooth Headphones','Electronics',2499.00),
('Water Bottle 1L','Home & Kitchen',199.00),
('Notebook - A4','Stationery',49.00),
('Office Chair','Furniture',5999.00),
('LED Desk Lamp','Home & Kitchen',999.00),
('USB-C Cable','Accessories',299.00),
('Smartphone Case','Accessories',399.00);
SELECT * FROM Products;
INSERT INTO Orders (CustomerID,OrderDate,ShipDate,OrderStatus) VALUES
(1,'2024-01-15','2024-01-17','Shipped'),
(2,'2024-02-05','2024-02-06','Shipped'),
(3,'2024-02-20','2024-02-27','Delivered'),
(4,'2024-03-10','2024-03-15','Delivered'),
(1,'2024-03-25','2024-03-27','Shipped'),
(5,'2024-04-02',NULL,'Processing'),
(6,'2024-04-18','2024-04-20','Delivered'),
(7,'2024-05-05','2024-05-09','Delivered'),
(8,'2024-05-20','2024-05-22','Shipped'),
(2,'2024-06-11','2024-06-13','Delivered'),
(3,'2024-07-01','2024-07-06','Delivered'),
(4,'2024-07-18','2024-07-22','Returned');
SELECT * FROM ORDERS;
INSERT INTO OrderDetails (OrderID,ProductID,Quantity,Price,Discount) VALUES
(1,1,2,499,0),
(1,4,5,49,0),
(2,2,1,2499,10),
(3,3,3,199,0),
(3,7,2,299,0),
(4,5,1,5999,5),
(5,1,1,499,0),
(5,8,2,399,0),
(6,6,1,999,0),
(7,2,1,2499,0),
(7,3,2,199,0),
(8,4,10,49,0),
(9,1,3,499,0),
(9,7,1,299,0),
(10,2,2,2499,5),
(11,5,1,5999,10),
(12,2,1,2499,0),
(12,8,1,399,0),
(4,1,1,499,0),
(2,4,2,49,0);
SELECT * FROM ORDERDETAILS;
SELECT * FROM Customers WHERE City='Mumbai';
SELECT Name, Category, UnitPrice
FROM Products
WHERE UnitPrice > 500;
SELECT COUNT(*) 
FROM Orders
WHERE OrderDate BETWEEN '2024-01-01' AND '2024-12-31';
SELECT DISTINCT Category
FROM Products;
SELECT *
FROM Customers
WHERE JoinDate > '2023-12-31';
SELECT *
FROM Orders
WHERE OrderStatus = 'Shipped';
SELECT Name, UnitPrice
FROM Products;
SELECT * FROM Orders
ORDER BY OrderDate DESC;
SELECT City, COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY City;
SELECT o.OrderID, p.Name, od.Quantity, od.Price
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.CustomerID = 1;
SELECT OrderID, ProductID, Quantity, Price,
       Quantity * Price AS TotalSales
FROM OrderDetails;
SELECT ProductID, SUM(Quantity * Price) AS TotalSales
FROM OrderDetails
GROUP BY ProductID;
SELECT MONTH(o.OrderDate) AS Month,
       SUM(od.Quantity * od.Price) AS Sales
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE YEAR(o.OrderDate) = 2024
GROUP BY MONTH(o.OrderDate);
SELECT o.CustomerID,
       SUM(od.Quantity * od.Price) AS TotalSales
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY o.CustomerID
ORDER BY TotalSales DESC
LIMIT 5;



 


