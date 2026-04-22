SELECT * FROM employee;
SELECT * FROM salary;

--Case Statement
SELECT salary_id,basic_salary
, CASE WHEN basic_salary >= 28000 THEN 'High Salary'
	   WHEN basic_salary BETWEEN 20000 AND 28000 THEN 'Average Salary'
	   WHEN basic_salary < 20000 THEN 'Too low'
	END AS RANGE
FROM salary
ORDER BY 2 DESC;

--JOINS (Two ways to write SQL queries:)
--#1. Using JOIN keyword between tables in FROM clause
SELECT T1.COLUMN1 AS C1, T1.COLUMN2 AS C2, T2.COLUMN3 AS C3
	FROM TABLE1 T1
	JOIN TABLE2 AS T2 ON T1.C1 = T2.C1 AND T1.C2 = T2.C2;

--Using , between tables in FROM clause
SELECT T1.COLUMN1 AS C1, T1.COLUMN2 AS C2, T2.COLUMN3 AS C3
	FROM TABLE1 AS T1, TABLE2 AS T2
WHERE T1.C1 = T2.C1
	AND T1.C2 = T2.C2;

DROP TABLE subject;

CREATE TABLE subject (
    subject_id SERIAL PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL
);

INSERT INTO subject (subject_id,subject_name)
VALUES
('678001','Mathematics'),
('678002','Physics'),
('678003','Chemistry'),
('678004','Computer Networks'),
('678005','Database Management Systems'),
('678006','Operating Systems'),
('678007','Data Structures and Algorithms'),
('678008','Software Engineering'),
('678009','Artificial Intelligence'),
('6780010','Machine Learning');


SELECT * FROM subject;

ALTER TABLE subject
ADD COLUMN class_name VARCHAR(50);

INSERT INTO subject(class_name)
VALUES
('Class 10'),
('Class 11'),
('Class 11'),
('Class 12'),
('B.Tech 2nd Year'),
('B.Tech 3rd Year'),
('B.Tech 2nd Year'),
('B.Tech 3rd Year'),
('B.Tech 4th Year'),
('B.Tech 4th Year');

--Fetch all the class names where Physics is taught as a subject
SELECT class_name
FROM subject
JOIN classes cls ON cls.subject_id = sub.subject_id
JOIN employee emp ON cls.employee_id = emp.employee_id
WHERE sub.subject_name = 'Physics';





