# 🏦 Bank Analytics — End-to-End Data Analytics Project

An end-to-end banking analytics project that transforms loan data into actionable business insights using **Excel, SQL/MySQL, and Power BI**.

The project follows a practical analytics pipeline:

**Raw Data → Excel Cleaning & Preparation → SQL Analysis → Power BI Dashboards → Business Insights**

---

## 📌 Project Overview

The objective of this project is to analyze banking and loan data across portfolio performance, funding, collections, interest, branches, geography, products, customer segments, loan status, and risk indicators.

The main analytics workbook contains **65,535 loan records** and a **56-column Bank Data Analytics** structure.

### Key verified KPIs

| KPI | Value |
|---|---|
| Total Funded Amount | ₹732.70M |
| Total Amount Collection | ₹814.90M |
| Total Interest Amount | ₹155.29M |
| Total Issued Loans | 65.5K |

> KPI values are taken from the supplied project workbook. Display formatting may vary slightly from the underlying values.

---

## 🛠️ Tech Stack

- **Microsoft Excel** — data cleaning, preparation, validation, exploratory analysis, pivot-style summaries
- **SQL / MySQL** — database loading, business-question analysis, aggregations, CTEs, window functions, KPI calculations
- **Power BI** — interactive dashboards, KPI cards, slicers, trends, categorical analysis and decision support
- **GitHub** — project documentation and portfolio presentation

---

## 🔄 End-to-End Pipeline

```text
                 ┌─────────────────────┐
                 │     Source Data     │
                 │   Banking / Loans   │
                 └──────────┬──────────┘
                            │
                            ▼
                 ┌─────────────────────┐
                 │    Excel Layer      │
                 │ Clean + Validate +  │
                 │ Prepare + Explore   │
                 └──────────┬──────────┘
                            │
                            ▼
                 ┌─────────────────────┐
                 │     SQL Layer       │
                 │ Load Data + Answer  │
                 │ Business Questions  │
                 └──────────┬──────────┘
                            │
                            ▼
                 ┌─────────────────────┐
                 │   Power BI Layer    │
                 │ Model + Visualize + │
                 │ Interact + Monitor  │
                 └──────────┬──────────┘
                            │
                            ▼
                 ┌─────────────────────┐
                 │ Business Insights   │
                 │ KPIs + Trends +     │
                 │ Risk + Segments     │
                 └─────────────────────┘
```

---

## 1. 📊 Excel — Data Cleaning & Preparation

The Excel workbook acts as the preparation and exploratory analysis layer.

The main **Bank Data Analytics** sheet contains 65,535 records with fields covering:

- Account and client information
- Bank and branch information
- State, city and region
- Demographic attributes
- Loan status and verification status
- Product and purpose information
- Disbursement dates
- Loan amount and funded amount
- Interest, fees and payment fields
- Default and delinquency indicators

The workbook also contains analysis-oriented sheets for KPI and dimensional analysis.

### Excel work performed

- Prepared the banking dataset for analysis
- Reviewed and organized analytical fields
- Used calculated/derived fields for time-based reporting
- Built supporting summaries for KPIs and business dimensions
- Structured analysis around branch, state, religion, product, grade, age, loan status, maturity, verification, default and delinquency

---

## 2. 🧮 Excel — Exploratory Analysis

The workbook includes supporting analysis for:

- Branch-wise Performance
- State-wise Loan
- Religion-wise Loan
- Product Group-wise Loan
- Disbursement Trend
- Grade-wise Loan
- Default Loan Count
- Delinquent Client Count
- Delinquent Loan Rate
- Default Loan Rate
- Loan Status-wise Loan
- Age Group-wise Loan
- No Verified Loans
- Loan Maturity

This layer helped identify the key questions that were later formalized and answered in SQL.

---

## 3. 🗄️ SQL — Database Loading

The SQL workflow creates a structured table named `bank_db` and loads the banking CSV data into MySQL.

The schema includes analytical fields such as:

```sql
account_id
client_id
loan_amount
funded_amount
disbursement_date
int_rate
total_pymnt
total_fees
total_rrec_int
loan_status
is_default_loan
is_delinquent_loan
```

The project also includes SQL for loading the CSV dataset with:

- `LOAD DATA LOCAL INFILE`
- CSV field mapping
- Data type definitions
- Table creation

---

## 4. 🔎 SQL — Business Question Analysis

The SQL analysis answers business questions such as:

### Portfolio KPIs
- Total approved / loan amount
- Total funded amount
- Total number of loans
- Total collection amount
- Total interest amount

### Performance
- Branch-wise interest, fees and revenue
- State-wise loan volume
- Religion-wise loan volume
- Product group-wise loans
- Grade-wise loans
- Loan-status analysis
- Loan maturity analysis

### Risk
- Default loan count
- Delinquent client count
- Delinquency rate
- Default rate
- Verification-status analysis

### Customer segmentation
- Age-group-wise loan analysis

---

## 5. 📈 SQL — Time-Series Analysis

A monthly disbursement analysis was created using a **CTE** and the `LEAD()` window function.

The analysis compares the current month's loan amount with the following month and calculates the percentage difference.

Example pattern:

```sql
WITH monthly_disbursement AS (
    SELECT
        YEAR(disbursement_date) AS year,
        MONTH(disbursement_date) AS month_number,
        MONTHNAME(disbursement_date) AS month_name,
        SUM(loan_amount) AS current_amount
    FROM bank_db
    GROUP BY year, month_number, month_name
)
SELECT
    year,
    month_number,
    month_name,
    current_amount,
    LEAD(current_amount)
        OVER (ORDER BY year, month_number, month_name) AS next_month_amount
FROM monthly_disbursement;
```

This supports trend analysis and period-over-period comparison.

---

## 6. 📊 Power BI — Dashboard Layer

The final reporting layer was developed in Power BI.

The supplied project contains two Power BI dashboard files:

- **Banking Analytics Dashboard**
- **Debit & Credit Analysis Dashboard**

The dashboard layer is designed to turn the analysis into an interactive reporting experience.

### Dashboard concepts

- KPI cards
- Interactive slicers
- Trend analysis
- Geographic and branch analysis
- Product and grade analysis
- Loan status analysis
- Risk indicators
- Customer segmentation
- Financial performance views

---

## 7. 💡 Key Business Areas Covered

The complete pipeline enables analysis across five major areas:

### Financial Performance
Funding, collections, interest and fees.

### Portfolio Volume
Loan counts across branches, states, products and segments.

### Risk Monitoring
Default, delinquency and verification status.

### Customer Segmentation
Age group, religion and other customer attributes available in the dataset.

### Trend Monitoring
Monthly disbursement patterns and period-over-period movement.

---

## 📁 Project Files

```bash
Bank_Analytics_Dashbaord-excel-sql-power_bi
│
├── Readme.md
├── .gitignore
├── bank_analytics_report_file.pdf
│
├── data/                                                                                      # Excel Dataset & Cleaning Workbook
│   ├── Bank_Analytics.xlsx
│   └── Debit_and_credit_Dataset.xlsx
│       
├── SQL_Script/                                                                                # SQL Business Analysis
│        ├── bank_analysis.sql
│        └── Debit_and_credit_analysis.sql
│                   └── Banking database creation, loading and business analysis queries        
│
├── Dashboard/
│      ├── excel_dashboard                                                                     # Excel Dashboard Files
│      │         └── Bank_Analytics_Project.xlsx
│      │                    └── Excel data, analysis sheets and dashboard-supporting outputs
│      │
│      ├── power_bi_dashboard_1                                                                # Power BI Dashboard Files
│      │         └── Banking_Analytics_Dashboard.pbix
│      │                    └── Main Power BI banking analytics dashboard
│      │
│      └── power_bi_dashboard_2
│                 └── Debit_and_Credit Analysis Dashboard.pbix
│                            └── Debit_and_credit analytics dashboard
│
└── images/                                                                                    # Images
        ├── Excel_Dashboard.png
        └── PowerBI_Dashboard.png
```

---

## 🎯 Business Value

This project demonstrates how raw banking data can be converted into a decision-support solution through a structured analytics workflow.

The final solution helps stakeholders:

- Monitor portfolio KPIs
- Compare branch and state performance
- Understand product and customer segments
- Track disbursement trends
- Identify default and delinquency patterns
- Review verification gaps
- Explore results interactively in Power BI

---

## 📌 Project Highlights

**Dataset:** 65,535 loan records  
**Main analytical sheet:** 56 columns  
**Total Funded Amount:** ₹732.70M  
**Total Collection:** ₹814.90M  
**Total Interest:** ₹155.29M  

### Skills demonstrated

`Excel` · `SQL` · `MySQL` · `Power BI` · `Data Cleaning` · `Data Analysis` · `KPI Reporting` · `Business Intelligence` · `Data Visualization`

---

## 👨‍💻 Portfolio Positioning

This project represents a complete **Data Analyst workflow** rather than a dashboard-only exercise:

> **Clean the data → Explore the data → Translate business questions into SQL → Build interactive Power BI reporting → Communicate business insights**

