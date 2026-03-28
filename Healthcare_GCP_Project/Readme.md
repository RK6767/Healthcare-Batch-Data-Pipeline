# Healthcare Data Engineering Pipeline (GCP)

## 🚀 Project Overview
This project implements an end-to-end data pipeline on GCP.

## 🏗️ Architecture
Cloud SQL → Dataproc (PySpark) → GCS → BigQuery

## 🔧 Technologies Used
- GCP (Cloud SQL, Dataproc, GCS, BigQuery)
- PySpark
- Python
- SQL

## 📊 Features
- Config-driven pipeline
- Full & Incremental load
- Watermark logic
- Audit logging (BigQuery)
- Pipeline logging (GCS + BigQuery)
- File archiving

## 📂 Data Flow
1. Data ingested from Cloud SQL
2. Processed using PySpark
3. Stored in GCS (JSON/CSV)
4. Loaded into BigQuery (Bronze Layer)
5. Audit logs maintained

## 📸 Screenshots
(Add screenshots here)

## 🧠 Learnings
- Built scalable ETL pipeline
- Implemented logging and monitoring
- Used GCP services integration