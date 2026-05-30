# Azure Data Engineering Project using Azure Data Factory

## Project Overview

This project demonstrates an end-to-end Azure Data Engineering pipeline built using Azure cloud services.  
The pipeline automates data ingestion, transformation, storage, and reporting workflows using Azure Data Factory and related services.

The project follows modern ETL/ELT architecture practices and implements scalable cloud-based data processing.

---

# Architecture

![Architecture](architecture/architecture.png)

---

# Tech Stack

| Service              | Purpose                |
|----------------------|------------------------|
| Azure Data Factory   | Pipeline orchestration |
| Azure Data Lake Gen2 | Data storage           |
| Azure Databricks     | Data transformation    |
| PySpark              | Data processing        |
| Azure SQL Database   | Data warehouse         |
| Power BI             | Data visualization     |
| GitHub               | Version control        |

---

# Project Workflow

## Step 1 — Data Ingestion
- Source data is ingested from CSV/API/SQL sources using Azure Data Factory.
- Raw files are stored in Azure Data Lake Gen2.

## Step 2 — Raw Layer (Bronze)
- Original source data is stored without modification.
- Used for historical tracking and auditing.

## Step 3 — Data Transformation (Silver)
- Data is cleaned and transformed using PySpark in Azure Databricks.
- Duplicate removal and null handling performed.

## Step 4 — Curated Layer (Gold)
- Business-ready aggregated datasets are generated.
- Optimized for analytics and reporting.

## Step 5 — Data Loading
- Processed data is loaded into Azure SQL Database.

## Step 6 — Reporting
- Power BI dashboards are created for business insights.

---

# Architecture Flow

```text
Source Data
     ↓
Azure Data Factory
     ↓
Azure Data Lake (Raw Layer)
     ↓
Azure Databricks / PySpark
     ↓
Processed Data Layer
     ↓
Azure SQL Database
     ↓
Power BI Dashboard
```

---

# Folder Structure

```text
azure-adf-data-engineering-project/
│
├── architecture/
│   └── architecture.png
│
├── pipelines/
│   └── ADF pipeline JSON files
│
├── datasets/
│   └── Dataset JSON files
│
├── linked_services/
│   └── Linked service configurations
│
├── sql/
│   └── SQL scripts
│
├── screenshots/
│   └── Project screenshots
│
├── adf_publish/
│   └── ARM templates
│
└── README.md
```

---

# Azure Data Factory Components Used

- Pipelines
- Copy Activity
- Data Flow
- Triggers
- Linked Services
- Datasets
- Integration Runtime

---

# Key Features

- Automated ETL pipeline
- Cloud-native architecture
- Scalable data processing
- Incremental data loading
- Parameterized pipelines
- Data Lake integration
- PySpark transformations
- SQL-based analytics
- Dashboard reporting

---

# Sample PySpark Transformation

```python
df = spark.read.csv("/raw/orders.csv", header=True)

clean_df = df.dropDuplicates()

clean_df.write.mode("overwrite").parquet("/processed/orders/")
```

---

# Sample SQL Query

```sql
SELECT
    customer_id,
    SUM(total_amount) AS total_sales
FROM orders
GROUP BY customer_id;
```

---

# Screenshots

## Azure Data Factory Pipeline

![Pipeline](screenshots/pipeline.png)


---

## Power BI Dashboard

![Dashboard](screenshots/Screenshot 2026-05-29 232005.png)

---

# How to Run the Project

## Prerequisites

- Azure Subscription
- Azure Data Factory
- Azure Storage Account
- Azure Databricks
- Azure SQL Database
- Power BI Desktop

---

# Learning Outcomes

This project helped in understanding:

- Azure Data Factory orchestration
- ETL/ELT workflows
- Cloud-based data engineering
- Data Lake architecture
- PySpark transformations
- SQL analytics
- Pipeline automation
- GitHub project management

