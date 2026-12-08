# End-to-End Azure Retail Data Engineering Pipeline (Medallion Architecture)

## Project Overview

This project implements a scalable, cloud-native **End-to-End Data Engineering Pipeline** on Microsoft Azure. It automates multi-source data ingestion from an **Azure SQL Database** and a **GitHub REST API (JSON)** into **Azure Data Lake Storage Gen2 (ADLS)** using **Azure Data Factory (ADF)**, followed by data cleansing, enrichment, and KPI aggregation in **Azure Databricks** using **PySpark** and **Delta Lake** (Medallion Architecture).

---

## Architecture & Data Flow

![Architecture Diagram](images/00_architecture_diagram.png)

### Tech Stack

- **Cloud Infrastructure:** Microsoft Azure (`rg-retail-de-pro`)
- **Data Ingestion & Orchestration:** Azure Data Factory (`adf-retail-ingestion-01`)
- **Data Lake Storage:** Azure Data Lake Storage Gen2 (`adlsretaildenoor01` / `retail-lakehouse`)
- **Source Database:** Azure SQL Database (`sqldb-retail-source`)
- **Data Processing & Lakehouse:** Azure Databricks (PySpark, Spark SQL, Delta Lake, Unity Catalog)

---

## Pipeline Implementation Details

### 1. Cloud Infrastructure Setup

Provisioned all core Azure services within a single resource group (`rg-retail-de-pro` in Central India) following enterprise naming conventions.

![Azure Resource Group](images/01_azure_resource_group.png)

### 2. Multi-Source Data Ingestion (Azure Data Factory)

Built an orchestrated ADF pipeline (`pl_ingest_retail_sources`) using sequential `Copy Data` activities to ingest raw data from heterogeneous sources into the Bronze layer in **Parquet** format:

- **Relational Source (Azure SQL):** `dbo.transactions`, `dbo.products`, and `dbo.stores` (schema & seed scripts available in `sql/`).
- **External API Source (HTTP/JSON):** Customer profiles fetched via REST endpoint.

![ADF Pipeline Run](images/02_adf_pipeline_success_run.png)

### 3. Raw Data Lake Storage (Bronze Layer)

Landed raw, unaltered Parquet datasets into structured directories (`customers`, `products`, `stores`, `transactions`) inside the ADLS Gen2 `bronze` container.

![ADLS Bronze Layer](images/03_adls_bronze_folders.png)

### 4. Medallion Transformation & Delta Tables (Databricks)

Designed a modular PySpark & SQL ETL workflow (`notebooks/01_retail_medallion_etl.ipynb`) to process data across three layers:

- **Bronze Layer:** Loaded raw Parquet tables into Databricks Catalog (`customers`, `products`, `stores`, `transactions`).
- **Silver Layer (`retail_silver_cleaned`):** Enforced strict schema casting (`int`, `double`, `date`), deduplicated customer records (`dropDuplicates`), performed inner joins across all 4 entities, and derived `total_amount` (`quantity * price`).
- **Gold Layer (`retail_gold_sales_summary`):** Aggregated sales metrics by date, product, category, and retail outlet (`total_quantity_sold`, `total_sales_amount`, `number_of_transactions`, `average_transaction_value`).

![Databricks Notebook Execution](images/05_databricks_notebook_execution.png)

![Databricks Unity Catalog Tables](images/04_databricks_catalog_tables.png)

---

## Repository Structure

```text
├── images/
│   ├── 00_architecture_diagram.png
│   ├── 01_azure_resource_group.png
│   ├── 02_adf_pipeline_success_run.png
│   ├── 03_adls_bronze_folders.png
│   ├── 04_databricks_catalog_tables.png
│   └── 05_databricks_notebook_execution.png
├── notebooks/
│   └── 01_retail_medallion_etl.ipynb
├── sql/
│   └── 01_create_and_seed_source_tables.sql
└── README.md
```
