# Freddie Mac CRT Mortgage Credit Risk & Portfolio Analytics

## Overview
An end-to-end mortgage credit risk and portfolio surveillance project built on **Freddie Mac Credit Risk Transfer (CRT)** loan-level data (`26SPL1`). The repository currently features a **MySQL** staging, cleaning, and risk-analysis workflow (`crt_26spl1_db`) paired with a multi-page interactive **Power BI** report (`crt_loan_analytics_clean`).

* **Portfolio Scale:** **45,669** loans representing **$14,139.18M** ($14.14B) in current unpaid principal balance (UPB).
* **Baseline Delinquency:** **0.66%** overall delinquency rate (**302** delinquent loans), concentrated in layered credit/leverage segments and specific counterparty/state pockets.

> **Project Status:** The initial MySQL warehouse/analytics script and Power BI reporting suite are complete. Planned updates include refactoring the SQL layer into a modular 5-script specification pipeline and adding a Python machine learning delinquency scoring module.

---

## Architecture & Workflow

```text
Freddie Mac CRT Dataset (26SPL1_20261001_lld.csv — 45,669 rows, 93 columns)
       │
       ▼
1. MySQL Data Warehouse & Risk Queries (crt_26spl1_db)
   ├── Raw VARCHAR staging ingestion (stg_crt_raw) via LOAD DATA LOCAL INFILE
   ├── Normalized tables: loans_origination & loan_performance
   ├── Sentinel code decoding (9999, 999, 9), YYYYMM date parsing, & category standardization
   └── Analytical queries (JOINs, CTEs, DENSE_RANK) & consolidated view (vw_crt_loan_analytics)
       │
       ▼
2. Power BI Interactive Report (crt_loan_analytics_clean.pbix)
   ├── Dedicated _Measures DAX table (SUMX UPB-weighted averages & ALLSELECTED shares)
   ├── Data quality audit summary (page6_data_quality.csv)
   └── Multi-page executive report + loan-level delinquent watchlist drill-through
