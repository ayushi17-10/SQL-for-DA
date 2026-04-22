
SELECT * FROM Product;

--FIRST_VALUE
--Write a query to display the most expensive product under each category (corresponding to each record)

SELECT *,
FIRST_VALUE(prod_name) OVER(PARTITION BY prod_category ORDER BY price DESC) AS most_exp_prod
FROM Product;

--LAST_VALUE
--Write a query to display the least expensive product under each category (corresponding to each record)

SELECT *,
FIRST_VALUE(prod_name)
	OVER(PARTITION BY prod_category ORDER BY price DESC) 
	AS most_exp_prod,
LAST_VALUE(prod_name)
	OVER(PARTITION BY prod_category ORDER BY price DESC
	range between unbounded preceding and unbounded following)
	AS least_exp_prod
FROM Product;

--Alternate way to write SQL query usung Window function

SELECT *,
FIRST_VALUE(prod_name)
	OVER w
	AS most_exp_prod,
LAST_VALUE(prod_name)
	OVER w
	AS least_exp_prod
FROM Product
WINDOW w AS (PARTITION BY prod_category ORDER BY price DESC
			range between unbounded preceding and unbounded following);

--Nth Value
--Write a query to display the second most expensive product under each category (corresponding to each record)

SELECT *,
FIRST_VALUE(prod_name)
	OVER w
	AS most_exp_prod,
LAST_VALUE(prod_name)
	OVER w
	AS least_exp_prod,
NTH_VALUE(prod_name,2)
	OVER w
	AS second_most_exp_prod
FROM Product
WINDOW w AS (PARTITION BY prod_category ORDER BY price DESC
			range between unbounded preceding and unbounded following);

--NTILE
--Write a query to segregate all the expensive products, mid range Electronics and the cheaper Electronics.

SELECT prod_name,
CASE WHEN x.buckets = 1 then 'Expensive Electronics'
	 WHEN x.buckets = 2 then 'Mid range Electronics'
	 WHEN x.buckets = 3 then 'Cheaper Electronics' END electronics_category
FROM(
	SELECT *,
	NTILE(3) OVER(ORDER BY price DESC) AS buckets
	FROM Product
	WHERE prod_category = 'Electronics') x;

-- CUME_DIST (Cumulative Distribution)
/* Value 1 <= CUME_DIST > 0 */
/* Formula = Current row no (or row no withvalue same as current row) / Total no of rows */

--Query to fetch all products which are constituting the first 30% of the data in products table based on price.
SELECT prod_name, (CUME_DIST_PERCENT||'%') AS CUME_DIST_PERCENT
FROM (	SELECT *,
		CUME_DIST() OVER(ORDER BY price DESC) AS CUME_DISTRIBUTION,
		ROUND(CUME_DIST() OVER(ORDER BY price DESC)::numeric * 100,2) AS CUME_DIST_PERCENT
		FROM Product) x
WHERE x.CUME_DIST_PERCENT <= 30;

--PERCENT_RANK(Relative rank of the current row  / Percentage ranking)
/* Value 1 <= PERCENT_RANK > 0 */
/* Formula = Current row no - 1 / Total no of rows - 1 */

--Query to identify how much percentage more expensive is "Sony WH-1000XM5 Headphones" when comapred to all products.

SELECT prod_name, per_rank
FROM(SELECT *,
	 PERCENT_RANK() OVER(ORDER BY price DESC) AS percentage_rank,
	 ROUND(PERCENT_RANK() OVER(ORDER BY price DESC)::numeric * 100,2) AS per_rank
	 FROM Product) x
WHERE x.prod_name = 'Sony WH-1000XM5 Headphones';











