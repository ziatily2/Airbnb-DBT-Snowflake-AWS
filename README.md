cat << 'EOF' > README.md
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
- AWS S3 (Storage)
- Python
- Git / GitHub

---

## Data Layers

### Bronze
Raw data ingested from staging tables.

Tables:
- bronze_bookings
- bronze_hosts
- bronze_listings

---

### Silver
Cleaned and standardized data.

Tables:
- silver_bookings
- silver_hosts
- silver_listings

Transformations include:
- data validation
- schema normalization
- enrichment logic

---

### Gold
Business-ready analytics models.

Tables:
- fact
- obt (One Big Table joining bookings, listings, and hosts)

---

## Project Structure

Airbnb-DBT-Snowflake-AWS
│
├── models
│   ├── bronze
│   ├── silver
│   └── gold
│
├── macros
├── snapshots
├── seeds
├── tests
│
├── dbt_project.yml
└── README.md

---

## Setup

### Create virtual environment

python -m venv .venv

Activate environment

Windows
.venv\Scripts\activate

Linux/Mac
source .venv/bin/activate

---

### Install dbt

pip install dbt-core dbt-snowflake

---

### Configure Snowflake connection

Create:

~/.dbt/profiles.yml

Example:

ilyas_project:
  outputs:
    dev:
      type: snowflake
      account: <account>
      user: <user>
      password: <password>
      role: ACCOUNTADMIN
      database: AIRBNB
      warehouse: COMPUTE_WH
      schema: dbt_schema
      threads: 4
  target: dev

---

## Run dbt pipeline

Run all models

dbt run

Run specific layers

dbt run --select bronze.*
dbt run --select silver.*
dbt run --select gold.*

---

## Author

Ilyas Ziat

Data Engineering Portfolio Project  
Snowflake | dbt | AWS | Python

EOF
