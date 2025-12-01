create database ss7_hw04;
use ss7_hw04;

create table Customers(
	customerId INT PRIMARY KEY,
    customerName varchar(100) NOT NULL,
    email varchar(100) NOT NULL,
    phone varchar(15),
    createdAt datetime
);

create table Orders(
	orderId INT PRIMARY KEY,
    customerId INT,
    orderDate datetime,
    totalAmount decimal(10,2) NOT NULL,
    foreign key (customerId) references Customers(customerId)
);

create table Products(
	productId INT primary key,
    productName varchar(255) NOT NULL,
    price decimal(10,2) NOT NULL,
    category varchar(255)
);

create table OrderDetails(
	orderDetailId INT primary key,
    orderId INT,
    productId INT,
    quantity INT NOT NULL,
    unitPrice decimal(10,2) NOT NULL,
    foreign key (orderId) references Orders(orderId),
    foreign key (productId) references Products(productId)
);

-- Tạo một view CustomerOrders với các cột: OrderID, CustomerName (họ và tên của khách hàng), OrderDate, TotalAmount 
CREATE VIEW vw_CustomerOrders AS
SELECT o.orderId, c.customerName, o.orderDate, o.totalAmount
FROM Orders o
JOIN Customers c ON c.customerId = o.customerId;

SELECT * FROM vw_CustomerOrders;

-- Cập nhật TotalAmount cho đơn hàng có OrderID là 1 thành 250.00
UPDATE vw_CustomerOrders SET totalAmount = 250 WHERE orderId = 1;