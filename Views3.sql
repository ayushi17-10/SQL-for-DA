SELECT * FROM tb_customer_data;
SELECT * FROM tb_product_info;
SELECT * FROM tb_order_details;

--Fetch the order summary (to be given to client/vendor)
--Rules when using CREATE OR REPLACE - (i) Cannot change column name
--									   (ii) Cannot change data type
--									   (iii) Cannot change order of columns
CREATE OR REPLACE VIEW order_summary
AS
SELECT o.order_id,o.date,p.prod_name,c.cust_name
, (p.price * o.quantity) - ((p.price * o.quantity) * dsc_percent::float/100) AS cost
,c.cust_id
FROM tb_customer_data C
JOIN tb_order_details o ON o.cust_id = c.cust_id
JOIN tb_product_info p ON p.prod_id = o.prod_id;

SELECT * FROM order_summary;

--Modify Views
SELECT * FROM order_summary_2;


ALTER VIEW order_summary RENAME COLUMN date TO order_date;
ALTER VIEW order_summary RENAME TO order_summary_2;


DROP VIEW order_summary_2;

CREATE OR REPLACE VIEW expensive_products
AS
SELECT * FROM tb_product_info WHERE price > 5000;

SELECT * FROM expensive_products;
SELECT * FROM tb_product_info;

ALTER TABLE tb_product_info ADD COLUMN prod_config VARCHAR(100);

INSERT INTO tb_product_info
VALUES ('P210','TEST','TEST',56788,NULL);


--Updatable Views
--1)View should be created using 1 table/view only

CREATE OR REPLACE VIEW expensive_products
AS
SELECT * FROM tb_product_info WHERE price > 5000;

SELECT * FROM expensive_products;
SELECT * FROM tb_product_info;

UPDATE expensive_products
SET prod_name = 'Airpods Pro' , brand = 'Apple'
WHERE prod_id = 'P210';

--Updatable Views
--2)View query cannot have distinct clause 

CREATE OR REPLACE VIEW expensive_products
AS
SELECT DISTINCT * FROM tb_product_info WHERE price > 5000;

SELECT * FROM expensive_products;

UPDATE expensive_products
SET prod_name = 'IPhone 17' , brand = 'Apple'
WHERE prod_id = 'P210';

--Updatable Views
--3)View query cannot have GROUP BY clause

CREATE VIEW order_count
AS
SELECT date, COUNT(1) AS no_of_order
FROM tb_order_details
GROUP BY date;

SELECT * FROM order_count;

UPDATE order_count
SET no_of_order = 0
WHERE date = '2025-01-10';

--Updatable Views
--4)If query contains WITH clause then cannot update such views.

--Updatable Views
--5)If query contains WINDOW functions then cannot update such views.

--With CHECK option

CREATE OR REPLACE VIEW apple_products
AS
SELECT * FROM tb_product_info WHERE brand = 'Apple'
with CHECK OPTION;

INSERT INTO apple_products
VALUES ('P215','Macbook air','Apple',2500,null);

SELECT * FROM tb_product_info;
SELECT * FROM apple_products;









