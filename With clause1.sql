SELECT * FROM Employee;

--Fetch Employees who earn more than average salary of all Employees

WITH average_salary (avg_sal) AS
					(SELECT CAST(AVG(salary) AS INT) FROM Employee)


SELECT * 
FROM Employee e , average_salary av
WHERE e.salary > av.avg_sal;


--Find stores who's sales were better than the average sales across all stores.

1) Total sales per each store --Total_sales

SELECT s.store_id, SUM(cost) AS total_sales_per_store
FROM Sales s
GROUP BY s.store_id;

2) Find the average sales with respect to all the stores. --Avg_sales

SELECT CAST(AVG(total_sales_per_store) AS INT) AS average_sales_for_all_stores
FROM (SELECT s.store_id, SUM(cost) AS total_sales_per_store
	  FROM Sales s
	  GROUP BY s.store_id) x;
	  
3) Find the stores where Total_sales > Avg_sales of all stores.

--WITH Clause
--Advantages of using WITH Clause : 1.Easy to read or readable.  2.Debugging becomes easy.  3.Performance increased.
WITH Total_sales (store_id,total_sales_per_store) AS
		(SELECT s.store_id, SUM(cost) AS total_sales_per_store
		 FROM Sales s
		 GROUP BY s.store_id),
		 avg_sales (avg_sales_for_all_store) AS
		 (SELECT CAST(AVG(total_sales_per_store) AS INT) AS average_sales_for_all_stores
		 FROM Total_sales)
SELECT *
FROM Total_sales ts
JOIN avg_sales av
ON ts.total_sales_per_store > av.average_sales_for_all_stores;


--Subqueries
SELECT * 
FROM (SELECT s.store_id, SUM(cost) AS total_sales_per_store
	  FROM Sales s
	  GROUP BY s.store_id) total_sales
JOIN (SELECT CAST(AVG(total_sales_per_store) AS INT) AS average_sales_for_all_stores
	  FROM (SELECT s.store_id, SUM(cost) AS total_sales_per_store
	 		FROM Sales s
	  		GROUP BY s.store_id) x) avg_sales
	  ON total_sales.total_sales_per_store > avg_sales.average_sales_for_all_stores;










