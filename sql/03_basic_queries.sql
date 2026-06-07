-- View all records
SELECT *
FROM employee_dw.employees;

-- Select specific columns
SELECT
  employee_id,
  full_name,
  department,
  salary
FROM employee_dw.employees;

-- Filter employees from IT department
SELECT
  employee_id,
  full_name,
  department,
  city,
  salary
FROM employee_dw.employees
WHERE department = 'IT';

-- Filter employees with salary greater than 50000
SELECT
  employee_id,
  full_name,
  department,
  salary
FROM employee_dw.employees
WHERE salary > 50000;
