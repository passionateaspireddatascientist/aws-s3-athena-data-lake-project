# AWS Data Lake Practice Project Using S3 and Athena

A beginner-friendly data engineering project that demonstrates how to build a simple data lake workflow using **Amazon S3, Amazon Athena, SQL, and AWS Glue Data Catalog concepts**.

This project uses raw employee CSV data stored in Amazon S3 and queries it using Athena external tables. It also includes SQL practice for filtering, aggregation, salary analysis, and basic analytical reporting.

---

## Project Objective

The objective of this project is to understand the core AWS data lake pattern:

```text
Raw CSV File
   ↓
Amazon S3 Data Lake
   ↓
Athena External Table
   ↓
SQL Queries
   ↓
Analytical Results
```

This project focuses on the fundamentals of:

- Storing raw files in Amazon S3
- Creating Athena databases and external tables
- Understanding Glue Data Catalog metadata
- Querying S3 data using SQL
- Practicing data analysis queries
- Applying cost-aware querying practices
- Cleaning up AWS resources after practice

---

## Tech Stack

| Category                      | Tools / Services                                            |
| ----------------------------- | ----------------------------------------------------------- |
| Cloud Storage                 | Amazon S3                                                   |
| Query Engine                  | Amazon Athena                                               |
| Metadata Catalog              | AWS Glue Data Catalog concepts                              |
| Query Language                | SQL                                                         |
| Data Format                   | CSV                                                         |
| Optional Optimization Concept | Parquet                                                     |
| Data Engineering Concepts     | Data Lake, External Table, Raw Layer, Query Result Location |

---

## Architecture

```text
employees.csv
   ↓
Amazon S3 Bucket
   ↓
raw/employees/ folder
   ↓
Athena External Table
   ↓
Glue Data Catalog Metadata
   ↓
SQL Queries
   ↓
Athena Query Results in S3
```

---

## Project Structure

```text
aws-s3-athena-data-lake-project/
│
├── README.md
├── .gitignore
│
├── data/
│   └── raw/
│       └── employees/
│           └── employees.csv
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_employees_table.sql
│   ├── 03_basic_queries.sql
│   ├── 04_analysis_queries.sql
│   ├── 05_cleanup.sql
│   └── 06_optional_ctas_parquet.sql
│
└── docs/
    └── architecture.md
```

---

## Sample Dataset

The project uses a simple employee dataset.

| employee_id | full_name     | department | city      | salary | joining_date |
| ----------- | ------------- | ---------- | --------- | -----: | ------------ |
| 101         | Ravi Kumar    | IT         | Hyderabad |  55000 | 2024-01-10   |
| 102         | Anjali Sharma | HR         | Bangalore |  48000 | 2023-11-15   |
| 103         | Sameer Khan   | Finance    | Mumbai    |  62000 | 2022-08-20   |
| 104         | Neha Reddy    | IT         | Chennai   |  58000 | 2024-03-05   |
| 105         | Arjun Mehta   | Sales      | Pune      |  45000 | 2023-06-12   |

---

## AWS Setup Steps

### 1. Create an S3 Bucket

Create a general purpose S3 bucket.

Example bucket name:

```text
yourname-employee-data-lake-2026
```

Recommended settings:

```text
Bucket type: General purpose
Block all public access: Enabled
Bucket versioning: Disabled for practice
Default encryption: SSE-S3
```

---

### 2. Create S3 Folders

Inside the bucket, create these folders:

```text
raw/employees/
athena-results/
```

Upload the file:

```text
data/raw/employees/employees.csv
```

to:

```text
s3://your-bucket-name/raw/employees/employees.csv
```

---

### 3. Open Athena Query Editor

Go to:

```text
AWS Console → Athena → Query Editor
```

Set the Athena query result location:

```text
s3://your-bucket-name/athena-results/
```

This folder is used by Athena to store query outputs.

---

## SQL Execution Order

Run the SQL scripts in this order.

### Step 1: Create Database

File:

```text
sql/01_create_database.sql
```

```sql
CREATE DATABASE IF NOT EXISTS employee_dw;
```

Select `employee_dw` as the database in Athena.

---

### Step 2: Create Employees External Table

File:

```text
sql/02_create_employees_table.sql
```

Before running, replace:

```text
s3://your-bucket-name/raw/employees/
```

with your actual S3 bucket path.

This table points to the CSV files stored in S3. The actual data remains in S3, while Athena/Glue Data Catalog stores only the table metadata.

---

### Step 3: Run Basic Queries

File:

```text
sql/03_basic_queries.sql
```

This includes:

- View all records
- Select specific columns
- Filter by department
- Filter by salary

---

### Step 4: Run Analysis Queries

File:

```text
sql/04_analysis_queries.sql
```

This includes:

- Employee count by department
- Average salary by department
- Highest salary employee
- Salary category using `CASE WHEN`

---

## Important Concepts

### Amazon S3

Amazon S3 is used as the raw data lake storage layer. In this project, the employee CSV file is stored in the `raw/employees/` folder.

### Athena

Athena is a serverless query engine that allows SQL queries directly on data stored in S3.

### External Table

An Athena external table stores schema and location metadata. The actual data is not copied into Athena; it remains in S3.

### Glue Data Catalog

Athena uses AWS Glue Data Catalog in the background to store metadata such as database name, table name, column names, data types, and S3 location.

### Query Result Location

Athena stores query results in an S3 folder. In this project, the folder is:

```text
athena-results/
```

---

## Cost Awareness

This project uses a very small CSV file, so Athena query cost should be minimal. Still, follow these cost-aware practices:

- Select only required columns.
- Avoid unnecessary `SELECT *` on large datasets.
- Use small files while practicing.
- Delete S3 buckets after practice.
- Drop Athena tables and databases after practice.
- Set an AWS budget alert.

---

## Cleanup

After practice, run:

```sql
DROP TABLE IF EXISTS employee_dw.employees;
DROP DATABASE IF EXISTS employee_dw;
```

Then delete the S3 bucket from the AWS Console.

This removes:

```text
S3 files
Athena query result files
Athena/Glue Data Catalog metadata
```

---

## Learning Outcome

By completing this project, you will understand how to:

- Store raw data in Amazon S3
- Create Athena databases and external tables
- Query CSV files directly from S3
- Understand Glue Data Catalog metadata
- Practice SQL for data analysis
- Apply basic data lake design principles
- Clean up AWS resources safely

---

## Author

**Madesh**  
Java Backend Developer | Data Engineering | SQL | Cloud Data Platforms
