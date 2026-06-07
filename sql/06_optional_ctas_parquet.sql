-- Optional Day 2 extension: Create a curated Parquet table using CTAS
-- Replace s3://your-bucket-name/curated/clean_employees/ with your actual S3 path.
-- The external_location folder must be empty before running CTAS.

CREATE TABLE employee_dw.clean_employees
WITH (
  format = 'PARQUET',
  external_location = 's3://your-bucket-name/curated/clean_employees/'
) AS
SELECT
  employee_id,
  full_name,
  department,
  city,
  salary,
  CAST(joining_date AS DATE) AS joining_date,
  CASE
    WHEN salary >= 60000 THEN 'High Salary'
    WHEN salary >= 50000 THEN 'Medium Salary'
    ELSE 'Low Salary'
  END AS salary_category
FROM employee_dw.employees
WHERE employee_id IS NOT NULL
  AND full_name IS NOT NULL
  AND department IS NOT NULL
  AND salary > 0;
