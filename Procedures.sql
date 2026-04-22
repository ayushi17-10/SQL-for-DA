--Que 1. What is a Procedure?
--Ans. i) Named block of code.
--	   ii) Stored in the database.
--	   iii) Procedure can include - sql queries,DML,DDL,DCL & TCL Commands,Collection types,Cursors,Loop & If Else statement
--	   variables,exception handling,etc.
--	   iv) It can be used to create complex queries, data validation, data cleanup amd much more.
--	   v) Procedures can do things which SQL Queries cannot.
--Que 2. What is the purpose of using a procedure?
--Ans. 
CREATE OR REPLACE PROCEDURE pr_name (p_name varchar,p_age int)
LANGUAGE plpgsql
AS $$
DECLARE
	variable
BEGIN
	PROCEDURE body - all logics
END;
$$
--Que 3. Syntax to create a procedure.
--Que 4. Create procedure without parameters.
--Que 5. Create procedure with parameters.
--Que 6. Create procedure for a realistic usecase