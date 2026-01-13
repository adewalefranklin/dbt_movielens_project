![dbt](https://img.shields.io/badge/dbt-core-orange)
![Snowflake](https://img.shields.io/badge/Snowflake-Data%20Warehouse-blue)

# 🎬 MovieLens dbt Analytics Project

This repository contains a complete **dbt analytics engineering project** built on top of the **MovieLens dataset**, using **Snowflake** as the data warehouse.

The project demonstrates end-to-end data modeling best practices, including:
- Source freshness & staging models
- Dimensional modeling (facts & dimensions)
- Incremental models
- Snapshots (SCD Type 2)
- Seeds
- Macros (UDF-style logic)
- Tests and documentation
- dbt lineage & dependency graph

---

## 🏗️ Project Architecture

The project follows a layered dbt architecture:



RAW (Snowflake)
│
├── staging (views)
│ └── src_*
│
├── dimensions (tables)
│ └── dim_*
│
├── facts (tables)
│ └── fct_*
│
├── marts (tables)
│ └── analytics-ready models
│
├── snapshots
│ └── SCD Type 2 historization
│
├── seeds
│ └── static reference datasets
│
└── macros
└── reusable SQL logic



---

## 🧩 Key Features Implemented

### ✅ Staging Layer
- Cleaned and typed raw MovieLens source tables
- Standardized column naming and casting
- Materialized as **views**

### ✅ Dimensions & Facts
- Star-schema friendly dimensions and fact tables
- Surrogate keys generated via hashing
- Materialized as **tables**

### ✅ Incremental Models
- Incremental fact model using `merge`
- Efficient processing of only new/changed records
- Demonstrates production-ready incremental loading patterns

### ✅ Snapshots (SCD Type 2)
- Implemented dbt snapshots for tag history
- Tracks historical changes with:
  - `dbt_valid_from`
  - `dbt_valid_to`
- Includes macro-based logic to identify **CURRENT vs HISTORICAL** records

### ✅ Seeds
- Static CSV datasets loaded via `dbt seed`
- Used for reference and lookup logic

### ✅ Macros
- Reusable macros for:
  - Surrogate key generation
  - SCD status classification

### ✅ Tests
- Schema tests:
  - `not_null`
  - `unique`
  - `relationships`
- Ensures data quality and referential integrity

### ✅ Documentation
- Auto-generated dbt documentation
- Full model lineage and dependency graph
- Served locally via `dbt docs serve`

---

## 🛠️ Tech Stack

- **dbt Core**
- **Snowflake**
- **SQL**
- **Git & GitHub**
- **Python (dbt runtime)**

---

## 🚀 Getting Started

### 1️⃣ Install dependencies
```bash
dbt deps
### 2️⃣ Run models
dbt run
### 3️⃣ Run tests
dbt test
### 4️⃣ Run snapshots
dbt snapshot
### 5️⃣ Generate documentation
dbt docs generate
dbt docs serve

### 📊 Example Use Cases

- Analyze movie ratings over time

- Track tag changes historically (SCD Type 2)

- Build analytics-ready marts for BI tools

- Demonstrate production-grade dbt patterns

🔒 Notes

profiles.yml is intentionally excluded from version control

Warehouse credentials are managed locally

dbt artifacts (target/, dbt_packages/) are ignored via .gitignore

📌 Status

✔ Completed
✔ Fully tested
✔ Production-style dbt project
✔ Portfolio-ready
