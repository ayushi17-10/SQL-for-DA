--Syntax
WITH [RECURSIVE] CTE_name AS
	(
		SELECT QUERY (Non Recursive query or the base query)
			UNION [ALL]
		SELECT QUERY (Recursive query using CTE_name [with a termination condition])
	)
SELECT * FROM CTE_name;


-- Queries:
-- Q1: Display number from 1 to 10 without using any built-in functions.

WITH RECURSIVE numbers AS 
	(
	 SELECT 1 AS n
	 UNION 
	 SELECT n+1
	 FROM numbers WHERE n<10
	)
SELECT * FROM numbers;

-- Q2: Find the hierarchy of employees under a given manager "Asha".
-- This query is question based 
WITH RECURSIVE employee_hierarchy AS (
    SELECT
        id,
        name,
        manager_id,
        designation,
        1 AS level
    FROM
        employee_details
    WHERE
        name = 'Asha'
    UNION ALL
    SELECT
        e.id,
        e.name,
        e.manager_id,
        e.designation,
        eh.level + 1
    FROM
        employee_details e
    JOIN
        employee_hierarchy eh ON e.manager_id = eh.id
)
SELECT
    eh2.id AS employee_id,
    eh2.name AS employee_name,
    ed2.name AS manager_name,
    eh2.level
FROM
    employee_hierarchy eh2
LEFT JOIN
    employee_details ed2 ON eh2.manager_id = ed2.id;

-- Q3: Find the hierarchy of manager under a given employee "David".

WITH RECURSIVE employee_hierarchy AS (
    SELECT
        id,
        name,
        manager_id,
        designation,
        1 AS level
    FROM
        employee_details
    WHERE
        name = 'David' -- Starting employee for whom we want to find managers
    UNION ALL
    SELECT
        e.id,
        e.name,
        e.manager_id,
        e.designation,
        eh.level + 1
    FROM
        employee_details e
    JOIN
        employee_hierarchy eh ON e.id = eh.manager_id -- Key change: Join on employee ID matching the manager_id from the previous iteration
)
SELECT
    eh2.id AS employee_id,
    eh2.name AS employee_name,
    ed2.name AS manager_name,
    eh2.level
FROM
    employee_hierarchy eh2
LEFT JOIN
    employee_details ed2 ON eh2.manager_id = ed2.id;