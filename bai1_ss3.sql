CREATE DATABASE bai1_ss3;
USE bai1_ss3;

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- Hiện tại đoạn code UPDATE hiện đang thiếu phần quan trọng nhất là WHERE để biết được chính xác điều kiện cần ở đây để cập nhật là gì (cụ thể là nhóm hàng thuộc category là Electronics )
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9;

-- Phương hướng giải quyết
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics'

-- ĐÓNG/MỞ SAFE MODE
SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = -1;