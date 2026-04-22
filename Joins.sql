CREATE TABLE employees (
    emp_id VARCHAR(10) PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id VARCHAR(10) NOT NULL,
    manager_id VARCHAR(10) NOT NULL
);

DROP TABLE employees;

INSERT INTO employees (emp_id, emp_name, dept_id, manager_id) VALUES
('E201', 'Amit Sharma', 'D10', 'M205'),          -- Top-level manager
('E202', 'Priya Verma', 'D20', 'M201'),
('E203', 'Rahul Mehta', 'D30', 'M201'),
('E204', 'Sneha Gupta', 'D20', 'M202'),
('E205', 'Vikram Singh', 'D10', 'M201'),
('E206', 'Kavita Das', 'D40', 'M203'),
('E207', 'Rohit Kumar', 'D30', 'M203'),
('E208', 'Nisha Jain', 'D50', 'M205'),
('E209', 'Deepak Yadav', 'D40', 'M206'),
('E210', 'Anjali Patel', 'D50', 'M205');



SELECT * FROM employees;


CREATE TABLE department (
    dept_id VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);


DROP TABLE department;


INSERT INTO department (dept_id, dept_name) VALUES
('D10', 'Human Resources'),
('D20', 'Finance'),
('D30', 'Information Technology'),
('D40', 'Marketing'),
('D50', 'Operations'),
('D60', 'Sales'),
('D70', 'Customer Support'),
('D80', 'Research and Development'),
('D90', 'Administration'),
('D100', 'Procurement');

SELECT * FROM department;


CREATE TABLE manager (
    manager_id VARCHAR(10) PRIMARY KEY,
    manager_name VARCHAR(50) NOT NULL,
    dept_id VARCHAR(10) NOT NULL
);

DROP TABLE manager;

INSERT INTO manager (manager_id, manager_name, dept_id) VALUES
('M201', 'Amit Sharma', 'D10'),
('M202', 'Priya Verma', 'D20'),
('M203', 'Rahul Mehta', 'D30'),
('M204', 'Sneha Gupta', 'D40'),
('M205', 'Vikram Singh', 'D50'),
('M206', 'Kavita Das', 'D60'),
('M207', 'Rohit Kumar', 'D70'),
('M208', 'Nisha Jain', 'D80'),
('M209', 'Deepak Yadav', 'D90'),
('M210', 'Anjali Patel', 'D100');

SELECT * FROM manager;


CREATE TABLE project (
    project_id VARCHAR(10) PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    team_member_id VARCHAR(10) NOT NULL
);


INSERT INTO project (project_id, project_name, team_member_id) VALUES
('P301', 'AI-Based Attendance System', 'TM201'),
('P302', 'E-Commerce Dashboard', 'TM202'),
('P303', 'Predictive Sales Analytics', 'TM203'),
('P304', 'IoT Smart Home Control', 'TM204'),
('P305', 'Healthcare Data Monitor', 'TM205'),
('P306', 'Customer Feedback NLP', 'TM206'),
('P307', 'Inventory Forecasting Tool', 'TM207'),
('P308', 'Financial Risk Analyzer', 'TM208'),
('P309', 'Chatbot Support System', 'TM209'),
('P310', 'Cybersecurity Threat Detector', 'TM210');


SELECT * FROM project;

CREATE TABLE company(
	comp_id  VARCHAR(10) PRIMARY KEY,
    comp_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL
);

DROP TABLE company;

INSERT INTO company (comp_id,comp_name,location)
VALUES ('C001','Techiezz','Hyderabad');

SELECT * FROM company;

CREATE TABLE family (
    member_id VARCHAR(10) PRIMARY KEY,
    parent_id VARCHAR(10),
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL
);


INSERT INTO family (member_id, parent_id, name, age) VALUES
('F1', NULL, 'Rajesh Kumar', 68),       -- Grandfather
('F2', NULL, 'Sunita Devi', 65),        -- Grandmother
('F3', 'F1', 'Amit Kumar', 40),            -- Son of Rajesh
('F4', 'F2', 'Rekha Kumari', 38),          -- Daughter of Sunita
('F5', 'F3', 'Rohan Kumar', 18),           -- Son of Amit
('F6', 'F3', 'Priya Kumari', 16),          -- Daughter of Amit
('F7', 'F4', 'Kunal Sharma', 20),          -- Son of Rekha
('F8', 'F4', 'Neha Sharma', 15),           -- Daughter of Rekha
('F9', 'F1', 'Suresh Kumar', 42),          -- Another son of Rajesh
('F10', 'F9','Ananya Kumari', 10);        -- Daughter of Suresh


SELECT * FROM family;

DROP TABLE IF EXISTS family;






