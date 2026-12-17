# Healthcare Claims Analytics & Payment Integrity

**Tech Stack:** Python | MySQL | Power BI

---

## 1. Problem Statement

Healthcare insurance companies process thousands of medical claims from hospitals and providers that can contain duplicate records, missing values, unusual billing amounts, and payment inconsistencies—leading to incorrect payouts, financial leakage, and operational delays.

This project analyzes synthetic healthcare claims data (`8,000` patients, `250` providers, `50,000` cleaned claims) using **Python**, **MySQL**, and **Power BI** to detect billing irregularities, evaluate payment and denial patterns, review provider performance, and surface actionable insights for payment integrity and operational efficiency.

---

## 2. Business Problems Investigated

| No. | Business Problem | What We Investigate |
| --- | --- | --- |
| 1 | **Duplicate claims** | Identify exact and potentially duplicated claims |
| 2 | **Payment discrepancies** | Compare billed, allowed, and paid amounts |
| 3 | **Unusual billing** | Flag negative or unusually high claim amounts |
| 4 | **Provider performance** | Compare billing, denial, and network patterns across providers |
| 5 | **Claim status** | Analyze Paid, Denied, and Pending claims and denial reasons |
| 6 | **Patient analysis** | Understand claim patterns by demographics, age group, and plan type |
| 7 | **Payment trends** | Track yearly and quarterly claim and payment trends |
| 8 | **Data quality** | Find missing values, formatting issues, and inconsistent dates |

---

## 3. Workflow & Project Structure

1. **Python ([python.ipynb](python.ipynb))** — Cleaned data (`750` exact duplicate claims removed; standardized `claim_status`, `gender`, and `specialty`; parsed mixed dates; flagged `45` negative billed claims and `207` invalid enrollment dates), exported cleaned CSVs, and loaded them into MySQL (`healthcare_claims`).
2. **MySQL ([claims.sql](claims.sql))** — Queried claim status distribution, denial drivers, network/specialty/state denial rates, top providers, and processing delays (`> 30` days).
3. **Power BI (`dashboard/`)** — Built a 3-page interactive dashboard covering executive KPIs, claims & payment analysis, and patient & provider insights.

```text
healthcare project/
├── raw/                        # Raw CSVs (patients, providers, claims)
├── dashboard/                  # Power BI dashboard screenshots
│   ├── image copy 2.png        # Page 1: Overview
│   ├── image copy.png          # Page 2: Claims & Payment Analysis
│   └── image.png               # Page 3: Patient & Provider Insights
├── python.ipynb                # Data cleaning, EDA & MySQL ETL
├── claims.sql                  # SQL analytical queries
├── patients_cleaned.csv        # Cleaned patients data (8,000 rows)
├── providers_cleaned.csv       # Cleaned providers data (250 rows)
└── claims_cleaned.csv          # Cleaned claims data (50,000 rows)
```

---

## 4. Key Insights

* **Claim Status:** `83.22%` Paid (`41,611`), `11.54%` Denied (`5,772`), and `5.23%` Pending (`2,617`).
* **Financials:** `$138.23M` total billed (`$138.13M` net of negative adjustments), `$47.57M` paid, and a `$10.14M` allowed-vs-paid gap across paid claims (largest in Inpatient claims).
* **Top Denial Drivers:** Missing prior authorization (`22.66%`) and Out-of-network (`19.58%`) account for `42.24%` of denials.
* **Network & Claim Type Risk:** Out-of-network claims have a `20.07%` denial rate vs. `9.15%` in-network; Inpatient claims have the highest denial rate (`14.59%`).
* **Processing Time:** Average `15.91` days (`14` days median), with `3,598` claims (`7.59%`) taking over `30` days.

---

## 5. Power BI Dashboard

### Overview
![Overview Dashboard](dashboard/image%20copy%202.png)

### Claims & Payment Analysis
![Claims and Payment Analysis Dashboard](dashboard/image%20copy.png)

### Patient & Provider Insights
![Patient and Provider Insights Dashboard](dashboard/image.png)
