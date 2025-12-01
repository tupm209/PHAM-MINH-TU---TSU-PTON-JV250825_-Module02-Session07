create database ss7_hw01;
use ss7_hw01;

create table Customers(
	customerId INT PRIMARY KEY,
    firstName varchar(50),
    lastName varchar(50),
    email varchar(100)
);

create table Orders(
	orderId INT PRIMARY KEY,
    customerId INT NOT NULL,
    orderDate date,
    totalAmount decimal(10,2),
    foreign key (customerId) references Customers(customerId)
);

create table Products(
	productId INT primary key,
    productName varchar(100),
    price decimal(10,2)
);

create table OrderItems(
	orderItemId INT primary key,
    orderId INT,
    productId INT,
    quantity INT,
    price decimal(10,2),
    foreign key (orderId) references Orders(orderId),
    foreign key (productId) references Products(productId)
);

CREATE INDEX idx_email ON Customers(email);
CREATE INDEX idx_orderDate ON Orders(orderDate);

CREATE VIEW vw_customerOrders AS
SELECT o.orderId, c.firstName, c.lastName, o.orderDate, o.totalAmount
FROM Orders o
JOIN Customers c ON o.customerId = c.customerId;

CREATE INDEX idx_orderId ON Orders(orderId);