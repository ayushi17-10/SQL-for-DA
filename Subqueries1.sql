--Whatb is a Sub-Query? How does SQL process a statement containing a sub-query?

/* Find the employees who's salary is more than the average salary earned by all employees.
1. Find the Average salary
2. Filter the employees based on the above result																			*/

--1st part
SELECT AVG(salary) FROM Employee; --6422.9166666666666667

--2nd part
SELECT * FROM Employee WHERE salary > 6422.9166666666666667;

--Complete query 
SELECT * --Outer query / Main Query
FROM Employee 
WHERE salary > (SELECT AVG(salary) FROM Employee); --SubQuery / Inner Query

--Scalar Subquery
--It always returns 1 row and 1 column 
SELECT e.*
FROM Employee e
JOIN  (SELECT AVG(salary) sal FROM Employee) avg_sal
ON e.salary > avg_sal.sal;  


--Multiple row subquery
--Subquery which returns multiple columns and multiple rows
--Subquery which returns only 1 columns and multiple rows

/*Question: Find the employees who earn the highest salary in each department. */

--Part 1 of query
SELECT department_name, MAX(salary)
FROM Employee 
GROUP BY department_name

SELECT * FROM Employee WHERE (department_name , salary) IN (SELECT department_name, MAX(salary)
															FROM Employee 
															GROUP BY department_name);

--Single column , multiple row subquery
/*Question: Find departments who do not have any employees*/

SELECT *
FROM Department 
WHERE (department_name)
NOT IN (SELECT DISTINCT department_name FROM Employee);


--Correlated Subquery
--A sub query which is related to outer query

/*Question: Find the employees in each department who earn more than the average salary in that department*/

SELECT * 
FROM Employee e1 
WHERE salary > (SELECT AVG(salary) 
				FROM Employee e2 
				WHERE e2.department_name = e1.department_name);


/*Question: Find departments who do not have any employees*/

SELECT *
FROM Department d
WHERE NOT EXISTS
(SELECT 1 FROM Employee e WHERE e.department_name = d.department_name);

--Just for clarity of usage of 1 because we want the entire column as 1 or can be any number.

SELECT 1 FROM Employee e WHERE e.department_name = 'Admin';


--Nested Subquery : Subquery inside a subquery

SELECT * FROM Sales;

/*Question: Find stores who's sales were better than the average sales across all stores */
/* 1) Find the total sales for each store.
   2) Find average sales for all the stores.
   3) Compare 1 & 2.
*/

/*Part 1 answer : SELECT store_name, sum(price) as total_sales
				  FROM Sales
				  GROUP BY store_name
*/
/*Part 2 answer : SELECT AVG(total_sales) AS sales
	  			  FROM(SELECT store_name, sum(price) as total_sales
	  			  FROM Sales
	  			  GROUP BY store_name) x
*/
--Part 3 / Final answer : 
SELECT *
FROM(SELECT store_name, sum(price) as total_sales
	FROM Sales
	GROUP BY store_name) sales
JOIN (SELECT AVG(total_sales) AS sales
	  FROM(SELECT store_name, sum(price) as total_sales
	  FROM Sales
	  GROUP BY store_name) x) avg_sales
ON sales.total_sales > avg_sales.sales;

--The above query returns the result correctly but it is not the correct way hence we use with clause to write the correct query

WITH sales AS 
		(SELECT store_name, sum(price) as total_sales
		 FROM Sales
		 GROUP BY store_name)
SELECT *
FROM sales
JOIN (SELECT AVG(total_sales) AS sales
	  FROM sales x) avg_sales
ON sales.total_sales > avg_sales.sales;
															
															
--Using a subquery in SELECT clause
/* Question: Fetch all employee details and add remarks to those employees who earn more than the average pay.*/

SELECT *
,       (CASE WHEN salary > (SELECT AVG(salary) FROM Employee)
             THEN 'Higher than average'
             ELSE NULL
        END) AS remarks
FROM Employee;

--Another method to write the query 

SELECT *
,       (CASE WHEN salary > avg_sal.sal
             THEN 'Higher than average'
             ELSE NULL
        END) AS remarks
FROM Employee
CROSS JOIN (SELECT AVG(salary) SAL FROM Employee) avg_sal;

															
--Using a subquery in HAVING clause
/*Question: Find the stores who have sold more unitsthan the average units sold by all stores.*/

--Part 1:
SELECT store_name,SUM(quantity)
FROM Sales
GROUP BY store_name;

--Part 2:
SELECT AVG(quantity)
FROM Sales;

--Final answer
SELECT store_name,SUM(quantity)
FROM Sales
GROUP BY store_name
HAVING SUM(quantity) > (SELECT AVG(quantity) FROM Sales);


--SQL Commands which allow Subquery
--Using a subquery in INSERT clause
/*Question: Insert data to employee history table. Make sure not insert duplicate records.*/
--WHERE condition inserts only those records which do not exist in the Employee_history table
--After not exist statement the SELECT statement checks whether the command returns any value

SELECT * FROM Employee_history;

INSERT INTO Employee_history
SELECT e.employee_id,e.employee_name,e.department_name,e.salary,d.location
FROM Employee e
JOIN Department d ON d.department_name = e.department_name
WHERE NOT EXISTS (SELECT 1 FROM Employee_history eh WHERE eh.emp_id = e.employee_id);


--Using a subquery in UPDATE clause
/*Question: Give 10% increment to all employees in Boston location based on the maximum salary earned by an employee in each department.
Only consider employees in Employee_history table.*/

UPDATE Employee e
SET salary = (SELECT MAX(salary) + (MAX(salary)* 0.1) -- 10% increment
              FROM Employee_history eh
              WHERE eh.emp_dept = e.department_name)
WHERE e.department_name IN (SELECT department_name
                             FROM department d
                             WHERE location = 'Boston')
AND e.employee_id IN (SELECT emp_id
                        FROM employee_history);



--Using a subquery in DELETE clause
/*Question: Delete all departments who do not have any employees*/

DELETE FROM Department
WHERE department_name IN (SELECT department_name
						  FROM Department d
						  WHERE NOT EXISTS
							(SELECT 1 
							 FROM Employee e 
							 WHERE e.department_name = d.department_name)
							);






