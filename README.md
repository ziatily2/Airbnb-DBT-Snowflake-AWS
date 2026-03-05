# 🏠 Airbnb DBT Snowflake AWS Project

## Overview
This project demonstrates an end-to-end **Data Engineering pipeline** using **Snowflake and dbt** to process Airbnb datasets including bookings, hosts, and listings.

The pipeline follows the **Medallion Architecture** to progressively transform raw data into analytics-ready datasets.

Bronze → Silver → Gold

---

## Architecture

CSV Data  
↓  
Snowflake Staging  
↓  
Bronze Layer (Raw Data)  
↓  
Silver Layer (Cleaned Data)  
↓  
Gold Layer (Analytics Models)

---

## Technologies

- Snowflake (Cloud Data Warehouse)
- dbt (Data Transformation)
- AWS S3
- Python
- Git / GitHub

---

## Data Layers

### Bronze
Raw data ingestion with minimal transformations.

Tables:
- bronze_bookings
- bronze_hosts
- bronze_listings

### Silver
Cleaned and standardized data.

Tables:
- silver_bookings
- silver_hosts
- silver_listings

### Gold
Analytics-ready models.

Tables:
- fact_table
- onebigtable (One Big Table combining bookings, listings, and hosts)

---

## Run the Project

Install dependencies
pip install dbt-core dbt-snowflake


Run dbt models
dbt run


Run specific layers
dbt run --select bronze.*
dbt run --select silver.*
dbt run --select gold.*


---

## Author

**Ilyas Ziat**

Data Engineering Portfolio Project  
Snowflake · dbt · AWS · Python
