CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(255),
    salary DECIMAL(10, 2)
);


INSERT INTO Employee (employee_id, employee_name,salary) VALUES
(1001, 'Monica', 5000.00),
(1002, 'Priyanka', 4500.00),
(1003, 'Rohit', 6000.00),
(1004, 'Corey', 8000.00),
(1005, 'Darwin', 6500.00),
(1006, 'Amit', 7200.00);

SELECT * FROM Employee;


CREATE TABLE Sales (
    store_id INT,
    store_name VARCHAR(100),
    product VARCHAR(100),
    quantity INT,
    cost NUMERIC(10,2)
);


INSERT INTO Sales (store_id, store_name, product, quantity, cost) VALUES
(1, 'MegaMart', 'Laptop', 5, 55000.00),
(1, 'MegaMart', 'Mouse', 25, 499.00),
(1, 'MegaMart', 'Keyboard', 18, 899.00),

(2, 'CityStore', 'Smartphone', 10, 22000.00),
(2, 'CityStore', 'Earphones', 40, 599.00),
(2, 'CityStore', 'Power Bank', 30, 1299.00),

(3, 'TechWorld', 'Monitor', 7, 12000.00),
(3, 'TechWorld', 'USB Cable', 50, 199.00),
(3, 'TechWorld', 'Hard Disk', 12, 4800.00),

(4, 'ElectroHub', 'Tablet', 8, 15000.00),
(4, 'ElectroHub', 'Charger', 35, 499.00),
(4, 'ElectroHub', 'Bluetooth Speaker', 15, 1800.00),

(5, 'ShopSmart', 'Smartwatch', 6, 3500.00),
(5, 'ShopSmart', 'Pendrive', 45, 350.00),
(5, 'ShopSmart', 'Router', 10, 1800.00),

(6, 'QuickBuy', 'Camera', 3, 42000.00),
(6, 'QuickBuy', 'Tripod', 12, 899.00),
(6, 'QuickBuy', 'Memory Card', 38, 799.00),

(7, 'TechBazaar', 'Gaming Console', 4, 39000.00),
(7, 'TechBazaar', 'Game Controller', 20, 2500.00);

SELECT * FROM Sales;






