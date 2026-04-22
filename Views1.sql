--View is a database object
--View is created over an SQL Query
--View does not store any data
--View is like a virtual table


CREATE TABLE tb_customer_data(
 	cust_id VARCHAR(10),
    cust_name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    address TEXT
);

INSERT INTO tb_customer_data (cust_id, cust_name, phone, email, address) VALUES
('C101', 'Amit Sharma', '9876543210', 'amit.sharma@example.com', 'Delhi, India'),
('C102', 'Priya Verma', '9123456780', 'priya.verma@example.com', 'Mumbai, India'),
('C103', 'Rohit Kumar', '9988776655', 'rohit.kumar@example.com', 'Bangalore, India'),
('C104', 'Sneha Rao', '9090909090', 'sneha.rao@example.com', 'Hyderabad, India'),
('C105', 'Arjun Singh', '9812345678', 'arjun.singh@example.com', 'Kolkata, India');

SELECT * FROM tb_customer_data;


CREATE TABLE tb_product_info (
    prod_id VARCHAR(10),
    prod_name VARCHAR(100),
    brand VARCHAR(100),
    price DECIMAL(10,2)
);


INSERT INTO tb_product_info (prod_id, prod_name, brand, price) VALUES
('P201', 'Smartphone X1', 'Samsung', 18999.00),
('P202', 'Laptop Pro 14', 'HP', 62999.00),
('P203', 'Wireless Earbuds', 'Boat', 1999.00),
('P204', 'Smartwatch Fit', 'Amazfit', 4999.00),
('P205', 'Bluetooth Speaker', 'JBL', 3499.00),
('P206', 'LED TV 43-inch', 'Sony', 42999.00);


SELECT * FROM tb_product_info;


CREATE TABLE tb_order_details (
    order_id VARCHAR(10) PRIMARY KEY,
    prod_id VARCHAR(10),
    cust_id VARCHAR(10),
    quantity INT,
    dsc_percent DECIMAL(5,2),
    date DATE
);


INSERT INTO tb_order_details (order_id, prod_id, cust_id, quantity, dsc_percent, date) VALUES
('O1001', 'P201', 'C101', 2, 10.00, '2025-01-10'),
('O1002', 'P203', 'C104', 1, 5.00, '2025-01-12'),
('O1003', 'P205', 'C102', 3, 15.00, '2025-01-15'),
('O1004', 'P202', 'C103', 1, 7.50, '2025-01-16'),
('O1005', 'P204', 'C105', 2, 12.00, '2025-01-18'),
('O1006', 'P206', 'C101', 1, 8.00, '2025-01-20'),
('O1007', 'P201', 'C102', 4, 5.00, '2025-01-22'),
('O1008', 'P203', 'C103', 2, 10.00, '2025-01-25'),
('O1009', 'P204', 'C104', 1, 6.00, '2025-01-26'),
('O1010', 'P205', 'C105', 5, 20.00, '2025-01-28');


SELECT * FROM tb_order_details;
