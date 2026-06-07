# Architecture

## AWS Data Lake Practice Project

```text
Local employees.csv
   ↓
Amazon S3 bucket
   ↓
raw/employees/employees.csv
   ↓
Athena external table
   ↓
AWS Glue Data Catalog metadata
   ↓
SQL analysis queries
   ↓
Athena query results stored in S3
```

## Layers

### Raw Layer

```text
s3://your-bucket-name/raw/employees/
```

Stores original CSV files without transformation.

### Query Result Layer

```text
s3://your-bucket-name/athena-results/
```

Stores Athena query output files.

### Optional Curated Layer

```text
s3://your-bucket-name/curated/clean_employees/
```

Can be used for Parquet CTAS output in the Day 2 extension.
