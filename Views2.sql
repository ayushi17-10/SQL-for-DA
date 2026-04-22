SELECT * FROM tb_customer_data;
SELECT * FROM tb_product_info;
SELECT * FROM tb_order_details;

--Fetch the order summary (to be given to client/vendor)
CREATE VIEW order_summary
AS
SELECT o.order_id,o.date,p.prod_name,c.cust_name
, (p.price * o.quantity) - ((p.price * o.quantity) * dsc_percent::float/100) AS cost
FROM tb_customer_data C
JOIN tb_order_details o ON o.cust_id = c.cust_id
JOIN tb_product_info p ON p.prod_id = o.prod_id;

SELECT * FROM order_summary;


--What is the main purpose of using a view /advantages of view
1)Security - By hiding the query used to generate the view.
2)To simplify complex SQL queries - (i)Sharing a view is better than sharing complex SQL queries.
									(ii)Avoid re-writing same complex query multiple times.

--We create roles because instead of sharing my database credentials to my vendors we can just shre the credentials of the role
CREATE ROLE james
LOGIN
PASSWORD 'james';

GRANT SELECT ON order_summary TO james;







