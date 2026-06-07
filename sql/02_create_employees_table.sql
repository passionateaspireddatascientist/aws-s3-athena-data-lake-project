-- Create Athena external table over employee CSV data in S3
-- Replace s3://your-bucket-name/raw/employees/ with your actual S3 folder path.

CREATE EXTERNAL TABLE IF NOT EXISTS employee_dw.employees (
  employee_id INT,
  full_name STRING,
  department STRING,
  city STRING,
  salary INT,
  joining_date STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION 's3://your-bucket-name/raw/employees/'
TBLPROPERTIES (
  'skip.header.line.count'='1'
);
