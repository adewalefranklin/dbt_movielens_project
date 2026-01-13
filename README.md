![dbt](https://img.shields.io/badge/dbt-core-orange)
![Snowflake](https://img.shields.io/badge/Snowflake-Data%20Warehouse-blue)

# 🎬 MovieLens dbt Analytics Project

This repository contains a complete **dbt analytics engineering project** built on top of the **MovieLens dataset**, using **Snowflake** as the data warehouse.

The project demonstrates end-to-end data modeling and analytics engineering best practices, including:

- Source modeling and staging
- Dimensional modeling (facts & dimensions)
- Incremental models
- Snapshots (SCD Type 2)
- Seeds
- Macros (UDF-style reusable logic)
- Tests and documentation
- dbt lineage and dependency graph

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

### Staging Layer
- Cleaned and typed raw MovieLens source tables
- Standardized column naming and casting
- Materialized as **views**

### Dimensions & Facts
- Star-schema friendly dimensions and fact tables
- Surrogate keys generated via hashing
- Materialized as **tables**

### Incremental Models
- Incremental fact model using `merge`
- Efficient processing of only new or changed records
- Production-ready incremental loading pattern

### Snapshots (SCD Type 2)
- dbt snapshots implemented for tag history
- Tracks historical changes using:
  - `dbt_valid_from`
  - `dbt_valid_to`
- Macro-based logic to classify records as **CURRENT** or **HISTORICAL**

### Seeds
- Static CSV datasets loaded via `dbt seed`
- Used for reference and lookup logic

### Macros
- Reusable macros for:
  - Surrogate key generation
  - SCD record status classification

### Tests
- Schema tests including:
  - `not_null`
  - `unique`
  - `relationships`
- Ensures data quality and referential integrity

### Documentation
- Auto-generated dbt documentation
- Full model lineage and dependency graph
- Served locally via dbt docs


---

## 🛠️ Tech Stack

- dbt Core
- Snowflake
- SQL
- Git & GitHub
- Python (dbt runtime)

---

## 🚀 Getting Started

Run the following commands in order:

```bash
dbt deps
dbt run
dbt test
dbt snapshot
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
