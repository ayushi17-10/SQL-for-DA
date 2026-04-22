CREATE TABLE sales_data (
    sales_date VARCHAR(20),
    customer_id VARCHAR(50),
    amount VARCHAR(20)
);

DROP TABLE sales_data;

INSERT INTO sales_data (sales_date, customer_id, amount) VALUES
('01-Jan-21', 'customer_1', '$50'),
('02-Jan-21', 'customer_1', '$50'),
('03-Jan-21', 'customer_1', '$50'),
('01-Jan-21', 'customer_2', '$100'),
('01-Jan-21', 'customer_2', '$100'),
('07-Jan-21', 'customer_2', '$100'),
('02-Feb-21', 'customer_2', '$-100'),
('05-Feb-21', 'customer_2', '$-100'),
('08-Feb-21', 'customer_2', '$-100'),
('08-Mar-21', 'customer_3', '$1'),
('09-Apr-21', 'customer_3', '$1'),
('02-Apr-21', 'customer_3', '$10'),
('04-Apr-21', 'customer_3', '$10'),
('09-May-21', 'customer_3', '$10'),
('14-May-21', 'customer_3', '$10'),
('22-May-21', 'customer_3', '$10'),
('25-May-21', 'customer_3', '$10');

SELECT * FROM sales_data;

CREATE EXTENSION tablefunc;

SELECT customer_id AS customer
,to_char(sales_date, 'Mon-YY')AS sales_date
,SUM(CAST(REPLACE(amount,'$','') AS int)) AS amount
FROM sales_data
GROUP BY customer_id,to_char(sales_date, 'Mon-YY')
ORDER BY 1;

SELECT * FROM crosstab('SELECT customer_id AS customer
						,to_char(sales_date, ''Mon-YY'') AS sales_date
						,CAST(REPLACE(amount,''$'','''') AS int) AS amount
						FROM sales_data
						GROUP BY customer_id,to_char(sales_date, ''Mon-YY'')
						ORDER BY 1;')
AS (customer varchar, Jan_21 int , Feb_21 int)






