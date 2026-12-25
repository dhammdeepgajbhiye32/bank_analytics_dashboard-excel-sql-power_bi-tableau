# 🏦 Banking & Financial Analytics Dashboard | Excel | SQL | Power BI | Tableau

## 📌 Project Overview

This project presents a complete **Bank Analytics Dashboard** built through an **end-to-end analyst workflow** — raw banking data was cleaned and structured in **Microsoft Excel**, analyzed using **SQL (MySQL)** to answer targeted business questions, and then visualized as interactive dashboards in **Power BI**.

The project covers two related datasets carried through the same pipeline:
- A **Loan Portfolio** dataset (65,535 loan accounts)
- A **Debit & Credit Transactions** dataset (100,000 transactions)

The analysis tracks overall **banking performance** by examining:
- Loan Funding, Collections & Interest
- Branch-wise & State-wise Performance
- Product Group & Grade-wise Loan Distribution
- Default & Delinquency Risk
- Customer Segmentation (Age Group, Religion, Verification Status)
- Disbursement Trends
- Credit vs. Debit Transaction Balance

The objective of this project is to transform raw banking transactional data into **actionable insights** that help credit, operations, and leadership teams understand **where lending risk sits and how healthy transaction activity is** across the business.

---

## 💼 Business Problem

Banks and lending institutions generate large volumes of loan and transaction data, but without proper analysis it becomes difficult to:

- Track **default and delinquency rates** across the loan portfolio.
- Identify which **branches, states, and products** drive loan volume and revenue.
- Understand **verification gaps** and their risk implications.
- Monitor **digital transaction health** (credit vs. debit balance) alongside lending risk.
- Compare banking performance **consistently across reporting tools**.

This project builds a reusable, three-tool analysis pipeline so stakeholders can monitor **key portfolio and transaction metrics** and identify the drivers behind risk and revenue.

---

## Table of Contents

- [Project Overview](#-project-overview)
- [Business Problem](#-business-problem)
- [Objectives](#-objectives)
- [Project Workflow](#-project-workflow)
- [Dashboard Features](#-dashboard-features)
- [Key KPIs](#-key-kpis)
- [Dashboard Images](#-dashboard-images)
- [SQL Business Analysis](#️-sql-business-analysis)
- [Key Insights](#-key-insights)
- [Business Recommendations](#-business-recommendations)
- [Dataset Information](#-dataset-information)
- [Tools & Technologies](#️-tools--technologies)
- [Data Cleaning & Preparation](#-data-cleaning--preparation)
- [Project Impact](#-project-impact)
- [Project Structure](#-project-structure)
- [How to Use](#️-how-to-use)
- [Author & Contact](#-author--contact)

---

## 🎯 Objectives

- Analyze overall **loan funding, collection, and interest performance**
- Identify **branch, state, religion, and product-group** patterns in loan volume
- Understand **default and delinquency rates** and what drives them
- Analyze **verification status gaps** across the loan portfolio
- Track **month-over-month disbursement trends**
- Assess **credit vs. debit transaction balance** across the banking network
- Build the analysis as an interactive dashboard in **Power BI**

---

## 🔄 Project Workflow

1. Data Collection (loan extract + transaction extract)
2. Data Cleaning & Preparation (Excel)
3. KPI & Pivot Table Development (Excel)
4. Business Analysis (SQL)
5. Time-Series & Risk Analysis (SQL)
6. Dashboard Development (Power BI)
7. Business Insight Generation
8. Final Reporting

---

## 📌 Dashboard Features

- ✅ Interactive **Excel Dashboard** (PivotTables, PivotCharts, Slicers, KPI Cards)
- ✅ **30-question SQL analysis layer** (MySQL) — 18 on loans, 12 on transactions
- ✅ **Power BI** — three report pages across two dashboard files: KPI cards, bar/pie/column charts, treemap, combo chart, donut, pivot table
- ✅ Cross-filtering **Slicers & Filters** on every platform
- ✅ Branch, State, Product, and Risk-level drill-down
- ✅ Consistent KPIs validated across Excel, SQL, and Power BI

---

## 📊 Key KPIs

- Total Loan Accounts           = **65,535**
- Total Funded Amount           = **₹732.70M**
- Total Amount Collection       = **₹814.90M**
- Total Interest Amount         = **₹155.29M**
- Default Rate                  = **1.56%** (1,020 accounts)
- Delinquency Rate              = **10.84%**
- Total Transactions            = **100,000**
- Credit-to-Debit Ratio         = **1.002** (₹127.60M credit vs. ₹127.29M debit)

---

## 📸 Dashboard Images

### Excel Dashboard
![Excel Dashboard 1](Images/excel_dashboards_images/Excel_Bank_Analytics_Dashboard_1.png)
- Interactive overview of **funding, collections, interest, and loan counts**, filterable by branch, state, and product group.

![Excel Dashboard 1](Images/excel_dashboards_images/Excel_Bank_Analytics_Dashboard_2.png)

![Excel Dashboard 1](Images/excel_dashboards_images/Excel_Dashboard_Credit_Dashboad.png)

### Power BI Dashboard
![Power BI Dashboard](Images/power_bi_dashboards_images/01_Loan_Protfolio_Performance_Dashboard.png)
- Three-page report combining **KPI cards, loan portfolio performance charts, banking operations breakdowns, and a debit/credit transaction view** for drill-down analysis.

![Power BI Dashboard](Images/power_bi_dashboards_images/02_Customer_Loan_&_Banking_Operation_Dashboard.png)

![Power BI Dashboard](Images/power_bi_dashboards_images/Debit_&_Credit_Card_Analysis_Dashboard.png)

![Power BI Dashboard](Images/power_bi_dashboards_images/Debit_&_Credit_Card_Analysis_Dashboard_2.png)

---

## 🗄️ SQL Business Analysis

30 business questions were answered directly against the cleaned data using MySQL (`bank_analysis.sql` and `Debit_and_credit_analysis.sql`):

### Loan Portfolio (`bank_analysis.sql`) — 18 Questions

| # | Business Question |
|---|---|
| 1 | Total loan (approved) amount |
| 2 | Total loan funded amount |
| 3 | Total number of loans |
| 4 | Total collection amount |
| 5 | Total interest amount |
| 6 | Branch-wise interest, fees & revenue |
| 7 | State-wise loan volume |
| 8 | Religion-wise loan volume |
| 9 | Product group-wise loan volume |
| 10 | Month-over-month disbursement trend |
| 11 | Grade-wise loan count |
| 12 | Count of default loans |
| 13 | Count of delinquent clients |
| 14 | Delinquency rate |
| 15 | Default rate |
| 16 | Loan status-wise breakdown |
| 17 | Age-group-wise loan distribution |
| 18 | Non-verified loan accounts |

### Debit & Credit (`Debit_and_credit_analysis.sql`) — 12 Questions

| # | Business Question |
|---|---|
| 1 | Total credit amount |
| 2 | Total debit amount |
| 3 | Credit-to-debit ratio |
| 4 | Net transaction amount |
| 5 | Account activity ratio |
| 6 | Transactions per month |
| 7 | Total transaction amount by branch |
| 8 | Total transaction amount by bank |
| 9 | Transaction method distribution |
| 10 | Branch-wise month-over-month growth |
| 11 | High-risk transaction flag |
| 12 | Suspicious transaction frequency |

---

## 📈 Key Insights

### 📌 Portfolio Risk
- The loan portfolio carries a **1.56% default rate** (1,020 of 65,535 accounts) and a **10.84% delinquency rate** — both manageable at the aggregate level but worth monitoring by segment.

### 📌 Branch & Geographic Performance
- **Uttar Pradesh** is the top state by loan value (₹135.4M), followed by **Punjab** (₹115.9M) and **Bihar** (₹93.3M).
- **Mathura** is the top-revenue branch at ₹26.6M in total payments received.

### 📌 Customer Segmentation
- Borrowers aged **26–45** make up roughly **68%** of all loans (23,592 in the 26–35 band and 20,648 in the 36–45 band), making this the core segment for both revenue and risk monitoring.

### 📌 Verification Gap
- About **65%** of accounts are marked "Not Available" or "Not Verified" on verification status, versus only 35% fully or source-verified — a documentation risk worth flagging to underwriting.

### 📌 Product & Term Concentration
- The **XLG** product group accounts for ₹642.7M of the ₹732.7M total loan amount (about **88%**), making it by far the dominant lending product.
- **36-month terms** dominate the portfolio (45,844 of 65,535 accounts, ~70%), with 60-month terms making up the remainder.

### 📌 Transaction Health
- Digital transactions are nearly balanced: **₹127.60M in credit vs. ₹127.29M in debit**, a credit-to-debit ratio of 1.002 and a net surplus of just ₹318K on ₹254.9M in total flow — indicating healthy, non-skewed transaction activity.

---

## 🚀 Business Recommendations

- Prioritize **verification follow-up** for the ~65% of accounts marked "Not Available" or "Not Verified" to close the documentation risk gap.
- Monitor **delinquency and default trends by branch and state** rather than at the aggregate level alone, since risk concentration can hide inside strong overall numbers.
- Review **product concentration risk**, given that the XLG product group represents 88% of total loan value.
- Use the **age 26–45 segment** as the primary focus for both retention and risk-based product design.
- Continue **monthly disbursement trend monitoring** using the LEAD()-based SQL analysis to catch funding slowdowns early.
- Track **credit-to-debit ratio** monthly as an early-warning signal for shifts in transaction behavior.

---

## 📂 Dataset Information

The project uses two related banking datasets, cleaned and loaded independently:

**Loan Portfolio Dataset** — 65,535 records across 56 fields, including:
- Account and Client Information
- Bank, Branch, State, and City
- Demographic Attributes (Age, Caste, Religion, Gender)
- Loan Status and Verification Status
- Product, Grade, and Purpose Category
- Disbursement Dates
- Loan Amount, Funded Amount, Interest, Fees, and Payment Fields
- Default and Delinquency Indicators

**Debit & Credit Transactions Dataset** — 100,000 records, including:
- Customer ID, Name, and Account Number
- Transaction Date, Type, Amount, and Running Balance
- Branch, Transaction Method, Currency, and Bank Name

---

## 🛠️ Tools & Technologies

- **Microsoft Excel** — PivotTables, PivotCharts, Slicers, KPI Cards
- **MySQL** — LOAD DATA INFILE, Joins, GROUP BY Aggregation, CASE Logic, CTEs, LEAD()/LAG() Window Functions
- **Power BI** — Data Modeling, KPI Cards, Multi-Visual Reporting, Cross-Filtering Slicers, Page Navigation

---

## 🧹 Data Cleaning & Preparation

The following **data cleaning & preparation** steps were performed in Excel before analysis:

- Validated and structured the 56-field loan export and 12-field transaction export into clean tabular sheets
- Built a **24-sheet workbook** separating raw data, KPI summaries, dimensional pivot tables, slicers, and dashboards for both datasets
- Built **PivotTables & PivotCharts** for every recurring metric — branch performance, state/religion/product breakdowns, disbursement trend, grade, default/delinquency counts, age group, verification status, and loan maturity
- Computed headline **KPIs** directly from PivotTable aggregates (funded amount, collections, interest, loan count, credit/debit totals)
- Added **Slicers** on both dashboard canvases so every KPI card and chart filters together interactively
- Kept the Excel PivotTable numbers as the reference baseline that the SQL queries and Power BI visuals were later checked against

---

## 💡 Project Impact

- Delivered a **validated, single source of truth** for loan and transaction metrics across Excel, SQL, and Power BI.
- Demonstrated the ability to take a project from **raw data cleaning through SQL analysis to multi-dashboard delivery** across two related datasets.
- Simplified a 65,535-row loan portfolio and a 100,000-row transaction ledger into **clear, interactive insights** for credit and operations stakeholders.
- Showcased practical skills in **Excel, SQL, and Power BI** within a single, consistent analytical workflow.

---

## 📂 Project Structure

```bash
Bank_Analytics_Dashboard/
│
├── Readme.md
├── .gitignore
├── Bank_Analytics_Project_Report.pdf
│
├── data/                                        # Excel Dataset & Cleaning Workbook
│   └── Bank_Analytics_Project.xlsx
│
├── sql/                                         # SQL Business Analysis
│   ├── bank_analysis.sql
│   └── Debit_and_credit_analysis.sql
│
├── dashboard/                                   # Power BI Dashboard Files
│   ├── Banking_Analytics_Dashboard.pbix
│   └── Debit___Credit_Analysis_Dashboard.pbix
│
└── images/                                      # Images
    ├── Excel_Dashboard.png
    └── PowerBI_Dashboard.png
```

---

## ▶️ How to Use

1. Download the project files (Excel workbook, both SQL scripts, and both `.pbix` files).
2. Open `Bank_Analytics_Project.xlsx` in Microsoft Excel to explore the cleaning steps, PivotTables, and Excel dashboards.
3. Run `bank_analysis.sql` and `Debit_and_credit_analysis.sql` in MySQL against the `bank_analysis` database to reproduce all 30 business-question queries.
4. Open `Banking_Analytics_Dashboard.pbix` in Power BI Desktop and use the slicers to filter both loan report pages.
5. Open `Debit___Credit_Analysis_Dashboard.pbix` in Power BI Desktop to explore the Overview and Transactions pages.

---

## 👨‍💻 Author & Contact

Dhammadeep Gajbhiye
Data Analyst
- Email: dhammdeepgajbhiye32@gamil.com
- LinkedIn: (https://linkedin.com/in/dhammadeep-gajbhiye-57b38b16a/)
- GitHub: (https://github.com/dhammdeepgajbhiye32)


⭐ If you like this project

Give it a ⭐ on GitHub and share your feedback.
