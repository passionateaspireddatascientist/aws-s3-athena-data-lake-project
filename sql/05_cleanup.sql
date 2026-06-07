-- Cleanup Athena/Glue metadata
-- This does not delete S3 files. Delete the S3 bucket separately from the AWS Console.

DROP TABLE IF EXISTS employee_dw.employees;
DROP DATABASE IF EXISTS employee_dw;
