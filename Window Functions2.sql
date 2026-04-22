
SELECT * FROM Employee;

SELECT department_name,MAX(salary) AS max_salary 
FROM Employee
GROUP BY department_name;

--1) Over clause doesn't let's SQL treat MAX as an aggregate function rather treat it like a window function
--2) Over is basically used to specify SQL that we need to create a window of records
--3) It creates one window for all records in the result and for that one window it applies the MAX(salary) function
SELECT e.*,
MAX(salary) OVER() AS max_salary 
FROM Employee e;

--If we want to find MAX(salary) corresponding to each department then we use Partition By
SELECT e.*,
MAX(salary) OVER(PARTITION BY department_name) AS max_salary 
FROM Employee e;


--ROW_NUMBER() assigns a unique value to each of the record in the table
SELECT e.*,
ROW_NUMBER() OVER(PARTITION BY department_name) AS rn 
FROM Employee e;

--Fetch the first 2 employees from each department to join the company.
SELECT * FROM (SELECT e.*,
			   ROW_NUMBER() OVER(PARTITION BY department_name ORDER BY employee_id) AS rn 
			   FROM Employee e) x
WHERE x.rn < 3;

--Fetch the top 3 employees in each department earning the max salary
SELECT * FROM (SELECT e.*,
			   RANK() OVER(PARTITION BY department_name ORDER BY salary DESC) AS rnk
			   FROM Employee e) y
WHERE y.rnk < 4;

--DENSE_RANK() is used to specify actual ranks of rows
SELECT e.*,
RANK() OVER(PARTITION BY department_name ORDER BY salary DESC) AS rnk,
DENSE_RANK() OVER(PARTITION BY department_name ORDER BY salary DESC) AS dense_rnk,
ROW_NUMBER() OVER(PARTITION BY department_name ORDER BY salary DESC) AS rn 
FROM Employee e;

--Fetch a query to display if the salary of an employee is higher,lower or equal to the previous employee
SELECT e.*,
LAG(salary,2,0) OVER(PARTITION BY department_name ORDER BY employee_id) AS prev_emp_salary
FROM Employee e;

SELECT e.*,
LAG(salary) OVER(PARTITION BY department_name ORDER BY employee_id) AS prev_emp_salary,
LEAD(salary) OVER(PARTITION BY department_name ORDER BY employee_id) AS next_emp_salary
FROM Employee e;

SELECT e.*,
LAG(salary) OVER(PARTITION BY department_name ORDER BY employee_id) AS prev_emp_salary,
CASE WHEN e.salary > LAG(salary) OVER(PARTITION BY department_name ORDER BY employee_id) THEN 'Higher than previous employee'
	 WHEN e.salary < LAG(salary) OVER(PARTITION BY department_name ORDER BY employee_id) THEN 'Lower than previous employee'
	 WHEN e.salary = LAG(salary) OVER(PARTITION BY department_name ORDER BY employee_id) THEN 'Equal to previous employee'
	 END sal_range
FROM Employee e;

