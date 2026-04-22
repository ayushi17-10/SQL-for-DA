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

CREATE TABLE Product (
    prod_id VARCHAR(10) PRIMARY KEY,
    prod_category VARCHAR(50),
    brand VARCHAR(50),
    prod_name VARCHAR(100),
    price NUMERIC(10,2)
);


INSERT INTO product (prod_id, prod_category, brand, prod_name, price) VALUES
('P001', 'Electronics', 'Samsung', 'Samsung Galaxy A55', 28999),
('P002', 'Electronics', 'Apple', 'iPhone 14', 61999),
('P003', 'Electronics', 'Xiaomi', 'Redmi Note 13', 17999),
('P004', 'Electronics', 'Sony', 'Sony WH-1000XM5 Headphones', 29999),
('P005', 'Electronics', 'Dell', 'Dell Inspiron 15 Laptop', 52999),

('P006', 'Home Appliance', 'LG', 'LG 260L Refrigerator', 27999),
('P007', 'Home Appliance', 'Samsung', 'Samsung 7kg Washing Machine', 23999),
('P008', 'Home Appliance', 'Philips', 'Philips Air Fryer XL', 15499),
('P009', 'Home Appliance', 'Dyson', 'Dyson V8 Vacuum Cleaner', 32999),
('P010', 'Home Appliance', 'Prestige', 'Prestige Induction Cooktop', 3499),

('P011', 'Fashion', 'Nike', 'Nike Air Max Shoes', 8499),
('P012', 'Fashion', 'Adidas', 'Adidas Running Shoes', 6999),
('P013', 'Fashion', 'Zara', 'Zara Summer Dress', 3999),
('P014', 'Fashion', 'Puma', 'Puma Sports Jacket', 4599),
('P015', 'Fashion', 'H&M', 'H&M Cotton Hoodie', 2499),

('P016', 'Grocery', 'Tata', 'Tata Premium Tea 1kg', 520),
('P017', 'Grocery', 'Aashirvaad', 'Aashirvaad Atta 10kg', 480),
('P018', 'Grocery', 'Nestle', 'Nestle Cornflakes 500g', 210),
('P019', 'Grocery', 'Amul', 'Amul Butter 500g', 265),
('P020', 'Grocery', 'Fortune', 'Fortune Sunflower Oil 1L', 150),

('P021', 'Beauty', 'Lakme', 'Lakme Sun Expert SPF 50', 499),
('P022', 'Beauty', 'Maybelline', 'Maybelline Mascara Waterproof', 399),
('P023', 'Beauty', 'Mamaearth', 'Mamaearth Facewash', 299),
('P024', 'Beauty', 'Nivea', 'Nivea Men Cream 75ml', 199),
('P025', 'Beauty', 'Dove', 'Dove Shampoo 650ml', 525),

('P026', 'Toys', 'Lego', 'Lego Classic Bricks Set', 2599),
('P027', 'Toys', 'Hot Wheels', 'Hot Wheels Car Pack', 899),
('P028', 'Toys', 'Barbie', 'Barbie Dream Doll', 1499),
('P029', 'Toys', 'Fisher Price', 'Baby Learning Walker', 3299),
('P030', 'Toys', 'Nerf', 'Nerf Elite Blaster', 2499);

SELECT * FROM Product;