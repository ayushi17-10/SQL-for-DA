

SELECT * FROM employees;

SELECT * FROM department;

SELECT * FROM manager;

SELECT * FROM project;

--Fetch employee name and department name they belong to.

--Inner Join / JOIN

--Inner Join = fetches matching records only

SELECT e.emp_name , d.dept_name
FROM employees e
INNER JOIN department d 
ON e.dept_id = d.dept_id;


--Fetch all employee name and department name they belong to.

--Left Join

--Left Join = Inner Join + Any additional records in the left table

SELECT e.emp_name , d.dept_name
FROM employees e
LEFT JOIN department d 
ON e.dept_id = d.dept_id;


--Fetch all employee name and department name they belong to.

--Right Join

--Right Join = Inner Join + Any additional records in the right table


SELECT e.emp_name , d.dept_name
FROM employees e
RIGHT JOIN department d 
ON e.dept_id = d.dept_id;


--Fetch details of all employees,thier department,their manager and the projects they are working on.

SELECT e.emp_name,d.dept_name,m.manager_name,p.project_name
FROM employees e
LEFT JOIN department d 
ON e.dept_id = d.dept_id
INNER JOIN manager m 
ON m.manager_id = e.manager_id
LEFT JOIN project p
ON p.team_member_id = e.emp_id;


--Full Outer Join = Inner Join
--				    + Any additional records in the left table
--					+ Any additional records in the right table

SELECT e.emp_name , d.dept_name
FROM employees e
FULL OUTER JOIN department d 
ON e.dept_id = d.dept_id;		


--Left Join ==> Left Outer Join
--Right Join ==> Right Outer Join
--Inner Join ==> Join
--Full Join ==> Full Outer Join


--Cross Join 

--Cross Join returns Cartesian Product

SELECT e.emp_name , d.dept_name
FROM employees e
CROSS JOIN department d;		

--Write a query to fetch employee name and their corresponding departments.
--Also make sure to display the company name and the company location corresponding to each employee.

SELECT e.emp_name , d.dept_name , c.comp_name , c.location
FROM employees e
INNER JOIN department d 
ON e.dept_id = d.dept_id
CROSS JOIN company c;


--Natural Join

SELECT e.emp_name,d.dept_name
FROM employees e
NATURAL JOIN department d;

ALTER TABLE department RENAME COLUMN dept_id TO id;


--Self Join

--Write a query to fetch the child name and their age corresponding to their parent name and parent age.

SELECT child.name AS child_name
, child.age AS child_age
, parent.name AS parent_name
, parent.age AS parent_age
FROM family AS child
JOIN family AS parent ON child.parent_id = parent.member_id;















