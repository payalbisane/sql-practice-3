CREATE DATABASE company_db;
USE company_db;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Sales');

INSERT INTO employees VALUES
(101, 'John', 'Doe', 60000, 3),
(102, 'Jane', 'Smith', 75000, 2),
(103, 'Sam', 'Wilson', 45000, 1),
(104, 'Lisa', 'Brown', 50000, 4),
(105, 'Mike', 'Davis', 80000, 3);

SELECT * FROM employees;
SELECT first_name, last_name, salary FROM employees;

SELECT * 
FROM employees
WHERE salary > 60000;

SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC;

SELECT DISTINCT department_id
FROM employees;

SELECT first_name, last_name, salary
FROM employees
WHERE department_id = 3 AND salary > 60000;

SELECT e.first_name, e.last_name, d.department_name
FROM employees e
JOIN departments d
  ON e.department_id = d.department_id;

SELECT * FROM employees LIMIT 3;
