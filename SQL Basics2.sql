DROP TABLE class;

CREATE TABLE class (
    class_id INT PRIMARY KEY,
    subject_id INT NOT NULL,
    employee_id INT NOT NULL,
    class_name VARCHAR(50) NOT NULL
);

INSERT INTO class (class_id, subject_id, employee_id, class_name) VALUES
(1, 101, 201, 'Class 1 - Mathematics'),
(2, 102, 202, 'Class 2 - Science'),
(3, 103, 203, 'Class 3 - English'),
(4, 104, 204, 'Class 4 - Social Studies'),
(5, 105, 205, 'Class 5 - Computer Science'),
(6, 106, 206, 'Class 6 - Physics'),
(7, 107, 207, 'Class 7 - Chemistry'),
(8, 108, 208, 'Class 8 - Biology'),
(9, 109, 209, 'Class 9 - Economics'),
(10, 110, 210, 'Class 10 - Geography');

SELECT * FROM class;
SELECT * FROM employee;


--Fetch the full name of all the employees who teach Mathematics
SELECT DISTINCT (emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME
FROM subject sub
JOIN class cls ON cls.subject_id = sub.subject_id
JOIN employee emp ON cls.employee_id = emp.employee_id
WHERE sub.subject_name = 'Mathematics';

--Fetch all employee who teach grade 8,9,10 and also fetch all the non-teaching staff
SELECT emp.department
,	(emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME
,	emp.email
,	(CASE WHEN emp.job_title = 'Accountant' THEN 'A'
		  WHEN emp.job_title = 'System Administrator' THEN 'SA'
		  END) AS job_title
,	emp.hire_date
FROM employee emp
JOIN class cls ON emp.employee_id = cls.employee_id
WHERE emp.department = 'Teaching'
AND class_name IN ('Class 8','Class 9','Class 10')
UNION ALL
SELECT department
,	(emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME,email
,	(CASE WHEN emp.job_title = 'Accountant' THEN 'A'
		  WHEN emp.job_title = 'System Administrator' THEN 'SA'
		  END) AS job_title
,	emp.hire_date
FROM employee emp
WHERE emp.department = 'Non-Teaching';

--Count no of students in each class
SELECT cls.class_id, COUNT(1) AS "No._of_Students"
FROM class cls
GROUP BY cls.class_id
ORDER BY cls.class_id;

--More than 100 students in each class
SELECT cls.class_id, COUNT(1) AS "No._of_Students"
FROM class cls
GROUP BY cls.class_id
HAVING COUNT(1) > 100
ORDER BY cls.class_id;

--SubQuery : Query inside a query 
--Fetch the details of parents having more than one kids going to this school
SELECT (P.FIRST_NAME||' '||P.LAST_NAME) AS PARENT_NAME
,	(S.FIRST_NAME||' '||S.LAST_NAME) AS STUDENT_NAME
,	S.AGE AS STUDENT_AGE
,	S.GENDER AS STUDENT_GENDER
,	(ADR.STREET||','||ADR.CITY||','||ADR.STATE||','||ADR.COUNTRY) AS ADDRESS
FROM PARENTS P
JOIN STUDENT_PARENT SP ON P.ID = SP.PARENT_ID
JOIN STUDENTS S ON S.ID = SP.STUDENT_ID
JOIN ADDRESS ADR ON P.ADDRESS_ID = ADR.ADDRESS_ID
WHERE P.ID IN ( SELECT PARENT_ID
				FROM STUDENT_PARENT SP
				GROUP BY PARENT_ID
				HAVING COUNT(1) > 1)
ORDER BY 1;

--Aggregate functions 
--AVG
SELECT AVG(SS.basic_salary) AS Avg_Salary
FROM salary ss
JOIN employee emp ON emp.employee_id = ss.salary_id
WHERE emp.department = 'IT';

--SUM
SELECT emp.department, SUM(SS.basic_salary) AS Avg_Salary
FROM salary ss
JOIN employee emp ON emp.employee_id = ss.salary_id
GROUP BY emp.department;

--MIN
SELECT emp.department, MIN(SS.basic_salary) AS Avg_Salary
FROM salary ss
JOIN employee emp ON emp.employee_id = ss.salary_id
GROUP BY emp.department;

--MAX
SELECT emp.department, MAX(SS.basic_salary) AS Avg_Salary
FROM salary ss
JOIN employee emp ON emp.employee_id = ss.salary_id
GROUP BY emp.department;

--Fetch all employee name and salary info
SELECT COUNT(1)
FROM employee emp
JOIN salary SS ON SS.salary_id = emp.employee_id
ORDER BY 1;

SELECT DISTINCT (emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME, ss.basic_salary
FROM employee emp
inner join salary ss ON ss.salary_id = emp.employee_id
ORDER BY 2;

SELECT COUNT(1)
FROM employee emp
LEFT JOIN salary SS ON SS.salary_id = emp.employee_id
ORDER BY 2;


SELECT DISTINCT (emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME, ss.basic_salary
FROM employee emp
left join salary ss ON ss.salary_id = emp.employee_id
ORDER BY 2;

SELECT COUNT(1)
FROM employee emp
RIGHT JOIN salary SS ON SS.salary_id = emp.employee_id
ORDER BY 2;


SELECT DISTINCT (emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME, ss.basic_salary
FROM employee emp
right join salary ss ON ss.salary_id = emp.employee_id
ORDER BY 2;


SELECT COUNT(1)
FROM employee emp
FULL OUTER JOIN salary SS ON SS.salary_id = emp.employee_id
ORDER BY 2;


SELECT DISTINCT (emp.FIRST_NAME||' '|| emp.LAST_NAME) AS FULL_NAME, ss.basic_salary
FROM employee emp
FULL OUTER JOIN salary ss ON ss.salary_id = emp.employee_id
ORDER BY 2;



