CREATE DATABASE Sales_Management_db;
USE Sales_Management_db;

-- PRODUCT
CREATE TABLE Product (
	Product_ID INT PRIMARY KEY AUTO_INCREMENT,
    Product_Name VARCHAR(255) NOT NULL,
    Manufacturer VARCHAR(255) NOT NULL,
    Price DECIMAL(15,2) NOT NULL,
    Stock INT NOT NULL
);

-- CUSTOMER
CREATE TABLE Customer (
	Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(255) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Address VARCHAR(255) NOT NULL
);

-- ORDERS
CREATE TABLE Orders (
	Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_Date TIMESTAMP,
    Total_Amount DECIMAL(15,2),
    Customer_ID INT NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

-- ORDER DITAIL
CREATE TABLE Order_Ditail (
	Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT NOT NULL,
    Price_at_time DECIMAL(15,2),
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

ALTER TABLE Orders
ADD Note TEXT;

ALTER TABLE Product
CHANGE Manufacturer Nha_San_Xuat VARCHAR(100);

DROP TABLE Orders;
DROP TABLE Order_Ditail;

INSERT INTO Product(Product_Name, Nha_San_Xuat, Price, Stock)
VALUES 
	('MacBook Air M2', 'Apple', 25000000, 10),
    ('Iphone 14', 'Apple', 15000000, 15),
    ('Dell XPS 13 ', 'DELL', 20000000, 30),
    ('HP Pavilion', 'HP', 15000000, 20),
    ('Asus TUF Gaming', 'ASUS', 30000000, 15);
    
INSERT INTO Customer(FullName, Email, Phone, Address)
VALUES 
	('Nguyen Van A', 'a@gamil.com', '0123456789', 'HCM'),
    ('Tran Thi B', 'b@gamil.com', '0234567891', 'HN'),
    ('Ta Van C', 'c@gamil.com', '0987654321', 'KH'),
    ('Trinh Thi D', 'd@gamil.com', '0876543219', 'ĐN'),
    ('Nguyen Minh Tuan', 'nguyenminhtuan26127@gmail.com', '0917129156', 'KH');
    
INSERT INTO Orders(Order_Date, Total_Amount, Customer_ID)
VALUES
	('2025-01-01', 45000000, 1),
    ('2025-03-02', 50000000, 4),
    ('2025-11-11', 100000000, 5),
    ('2025-11-21', 55000000, 1),
    ('2025-12-11', 75000000, 3);
    
INSERT INTO Order_Ditail
VALUES
	(1, 1, 1, 25000000),
    (1, 2, 1, 20000000),
    (2, 2, 1, 20000000),
    (3, 4, 1, 15000000),
    (4, 3, 1, 18000000);
    
UPDATE Product
SET Price = Price * 1.1 
WHERE Nha_San_Xuat = 'Apple'
	AND Product_ID > 0;

DELETE FROM Customer
WHERE Phone IS NULL;

SELECT * FROM Product
WHERE Price BETWEEN 10000000 AND 20000000;

SELECT Product_Name 
FROM Product
JOIN Order_Ditail ON Product.Product_ID = Order_Ditail.Product_ID
WHERE Order_Ditail.Order_ID = 1;

SELECT *FROM Customer
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Orders
    WHERE Order_ID IN (
        SELECT Order_ID
        FROM Order_Ditail
        WHERE Product_ID IN (
            SELECT Product_ID
            FROM Product
            WHERE Product_Name = 'MacBook Air M2'
        )
    )
);





