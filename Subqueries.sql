CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(255),
    department_name VARCHAR(255),
    salary DECIMAL(10, 2)
);

INSERT INTO Employee (employee_id, employee_name, department_name, salary) VALUES
(1001, 'Monica', 'Admin', 5000.00),
(1002, 'Priyanka', 'Admin', 4500.00),
(1003, 'Rohit', 'IT', 6000.00),
(1004, 'Corey', 'HR', 8000.00),
(1005, 'Darwin', 'Finance', 6500.00),
(1006, 'Amit', 'IT', 7200.00),
(1007, 'Sneha', 'Finance', 5800.00),
(1008, 'Raj', 'Admin', 5100.00),
(1009, 'Kavita', 'HR', 7600.00),
(1010, 'Nikhil', 'IT', 6900.00),
(1011, 'Ananya', 'Finance', 6400.00),
(1012, 'Vikram', 'Admin', 4700.00),
(1013, 'Deepa', 'HR', 7800.00),
(1014, 'Manish', 'IT', 6200.00),
(1015, 'Pooja', 'Finance', 5900.00),
(1016, 'Karan', 'Admin', 5300.00),
(1017, 'Aisha', 'HR', 8100.00),
(1018, 'Sanjay', 'Finance', 6100.00),
(1019, 'Neha', 'IT', 7000.00),
(1020, 'Ramesh', 'Admin', 5600.00),
(1021, 'Tina', 'Finance', 6750.00),
(1022, 'Rahul', 'HR', 8300.00),
(1023, 'Divya', 'IT', 7150.00),
(1024, 'Varun', 'Finance', 6250.00);

SELECT * FROM Employee;

DROP TABLE Department;


CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    department_name VARCHAR(50) ,
    location VARCHAR(50)
);


INSERT INTO Department (dept_id, department_name, location) VALUES
(1, 'Admin', 'New York'),
(2, 'Finance', 'Chicago'),
(3, 'IT', 'San Francisco'),
(4, 'Marketing', 'Los Angeles'),
(5, 'Admin', 'Boston'),
(6, 'Finance', 'Houston'),
(7, 'IT', 'Dallas'),
(8, 'Marketing', 'Seattle'),
(9, 'Human Resources', 'Denver'),
(10, 'Sales', 'Atlanta'),
(11, 'Operations', 'Austin'),
(12, 'Finance', 'Philadelphia'),
(13, 'Admin', 'Phoenix'),
(14, 'Marketing', 'Miami'),
(15, 'Research and Development', 'Portland'),
(16, 'IT', 'Detroit'),
(17, 'Sales', 'San Jose'),
(18, 'Customer Support', 'San Diego'),
(19, 'Finance', 'Las Vegas'),
(20, NULL, 'Tampa'),   -- NULL department_name
(21, 'Operations', 'Washington D.C.'),
(22, 'Marketing', 'Orlando'),
(23, 'Admin', 'Minneapolis'),
(24, 'Finance', 'Cleveland');

SELECT * FROM Department;


CREATE TABLE Sales (
    store_id INT,
    store_name VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);


INSERT INTO Sales (store_id, store_name, product_name, quantity, price) VALUES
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
(4, 'ElectroHub', 'Bluetooth Speaker', 15, 1800.00),

(5, 'ShopSmart', 'Smartwatch', 6, 3500.00),
(5, 'ShopSmart', 'Pendrive', 45, 350.00),
(5, 'ShopectroHub', 'Charger', 35, 499.00),
(4, 'ElSmart', 'Router', 10, 1800.00),

(6, 'QuickBuy', 'Camera', 3, 42000.00),
(6, 'QuickBuy', 'Tripod', 12, 899.00),
(6, 'QuickBuy', 'Memory Card', 38, 799.00),

(7, 'TechBazaar', 'Gaming Console', 4, 39000.00),
(7, 'TechBazaar', 'Game Controller', 20, 2500.00);

SELECT * FROM Sales;

CREATE TABLE Employee_history (
    emp_id INT,
    emp_name VARCHAR(255),
    emp_dept VARCHAR(255),
    salary DECIMAL(10, 2),
	location VARCHAR(50)
);

DROP TABLE Employee_history;

SELECT * FROM Employee_history;


