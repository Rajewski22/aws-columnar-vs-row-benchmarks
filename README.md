# AWS Data Formats & ETL Benchmarks (NYC Taxi)

Engineering thesis project at the University of Lodz (B.Eng. in Data Analysis) focused on ETL pipelines and query/storage behavior across raw CSV, Parquet, and partitioned Parquet datasets.

## Repository Structure

- `etl/` — PySpark scripts handling data ingestion, cleaning, type casting, transformations, and output writing.
- `sql/` — SQL benchmark queries testing aggregations, `GROUP BY`, and filtering across `raw_csv`, `parquet_unpartitioned`, and `parquet_partitioned`.

## Tech Stack

- **Processing & ETL:** Python, PySpark
- **Querying:** SQL
- **Storage & Formats:** AWS, CSV, Apache Parquet

## Key Takeaways

- Raw CSV requires defensive type casting and string cleaning (`CAST`, `REPLACE`, `TRY`) during queries/pipelines.
- Columnar storage (Parquet) and partitioning improve read efficiency and reduce scanned data volume on analytical workloads.
- Proper schema handling and data validation are critical before downstream analytics and reporting.
