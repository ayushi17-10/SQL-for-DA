CREATE TABLE products (
	 product_code VARCHAR(10),
	 product_name VARCHAR(255),
	 price DECIMAL(10),
	 quant_remaning DECIMAL(10),
	 quant_sold DECIMAL(10)
);

INSERT INTO products(product_code,product_name,price,quant_remaning,quant_sold) VALUES
('P1','Iphone 13 Pro Max',36000,5,195),
('P2','Airpods Pro',7800,10,120),
('P3','Macbook Pro 16',250000,6,89),
('P4','iPad Air',56000,12,34);

SELECT * FROM products;

CREATE TABLE sales (
 order_id VARCHAR(10),
 order_date DATE,
 product_code VARCHAR(10),
 quant_ordered DECIMAL(10),
 sale_price DECIMAL(10,2)
);

INSERT INTO sales(order_id,order_date,product_code,quant_ordered,sale_price) VALUES
('O1','2025-02-10','P1',100,125000),
('O2','2025-06-20','P1',50,60800),
('O3','2025-09-25','P1',45,540020);

SELECT * FROM sales;

--For every Iphone 13 Pro Max sale, modify the database tables accordingly.

CREATE OR REPLACE PROCEDURE pr_buy_products()
LANGUAGE plpgsql
AS $$
DECLARE
	v_product_code VARCHAR(20);
	v_price		   float;
BEGIN
	SELECT product_code,price
	INTO v_product_code,v_price
	FROM products
	WHERE product_name = "Iphone 13 Pro Max";

	INSERT INTO sales(order_id,order_date,product_code,quant_ordered,sale_price) 
		VALUES(current_date,v_product_code,1,(v_price*1));

	UPDATE products
	SET quant_reamining = (quant_reamining - 1)
	   ,quant_sold = (quant_sold + 1)
	WHERE product_code = v_product_code;

	RAISE NOTICE 'Product Sold!';
END;
$$

CALL pr_buy_products();

--For every given product and the quantity,
--	1) check if product is available based on the required quantity.
--	2) if available then modify the database tables acordingly.



CREATE OR REPLACE PROCEDURE pr_buy_products(p_product_name varchar, p_quantity int)
LANGUAGE plpgsql
AS $$
DECLARE
	v_product_code VARCHAR(20);
	v_price		   float;
	v_cnt		   int;
BEGIN
	SELECT COUNT(1)
	INTO v_cnt
	FROM products
	WHERE product_name = p_product_name
	AND quant_reamining >= p_quantity;

	IF v_cnt > 0 THEN 
		SELECT product_code,price
		INTO v_product_code,v_price
		FROM products
		WHERE product_name = p_product_name;
	
		INSERT INTO sales(order_id,order_date,product_code,quant_ordered,sale_price) 
			VALUES(current_date,v_product_code,p_quantity,(v_price*p_quantity));
	
		UPDATE products
		SET quant_reamining = (quant_reamining - p_quantity)
		   ,quant_sold = (quant_sold + p_quantity)
		WHERE product_code = v_product_code;
	
		RAISE NOTICE 'Product Sold!';
	ELSE
		RAISE NOTICE 'Insufficient Quantity!';
	END IF;
END;
$$


CALL pr_buy_products('iPad Air',1);




