-- Count employees by department
SELECT
  department,
  COUNT(*) AS employee_count
FROM employee_dw.employees
GROUP BY department
ORDER BY employee_count DESC;

-- Average salary by department
SELECT
  department,
  ROUND(AVG(salary), 2) AS avg_salary
FROM employee_dw.employees
GROUP BY department
ORDER BY avg_salary DESC;

-- Minimum, maximum, and average salary by department
SELECT
  department,
  MIN(salary) AS min_salary,
  MAX(salary) AS max_salary,
  ROUND(AVG(salary), 2) AS avg_salary
FROM employee_dw.employees
GROUP BY department;

-- Highest salary employee
SELECT
  full_name,
  department,
  salary
FROM employee_dw.employees
ORDER BY salary DESC
LIMIT 1;

-- Salary category using CASE WHEN
SELECT
  employee_id,
  full_name,
  department,
  salary,
  CASE
    WHEN salary >= 60000 THEN 'High Salary'
    WHEN salary >= 50000 THEN 'Medium Salary'
    ELSE 'Low Salary'
  END AS salary_category
FROM employee_dw.employees;
