# HNG Ride – Business & Revenue Analysis (SQL)

## 📌 Project Overview

This project presents a comprehensive SQL-based business analysis of **HNG Ride**, a ride-hailing platform, covering the period **June 2021 to December 2024**. The objective was to analyze operational performance across drivers, riders, revenue, and payment behavior to support data-driven decision-making.

The analysis focuses on identifying trends, inefficiencies, and high-performing segments that management can leverage to improve operational efficiency and profitability.

---

## 🎯 Business Objectives

The project was designed to answer key business questions, including:

* Identifying top-performing and most consistent drivers
* Analyzing rider retention over time
* Understanding revenue growth trends (YoY & quarterly)
* Evaluating payment behavior and non-cash usage
* Ranking top earners by city
* Selecting drivers eligible for performance incentives

---

## 🗂️ Data Description

The analysis was conducted using four relational datasets (tables):

* **drivers_clean**
  Driver information including city and performance ratings

* **riders_clean**
  Rider profiles and signup dates

* **rides_clean**
  Ride-level data including distance, fare, timestamps, and ride status

* **payments_clean**
  Payment transactions, methods, amounts, and dates

> ⚠️ Note:
> The raw datasets are **not included** in this repository. Data was accessed via database tables as part of an internship-style case study. All transformations, cleaning steps, and analysis logic are documented through SQL queries.

---

## 🧹 Data Cleaning & Preparation

Key data preparation steps included:

* Removing duplicate records
* Handling missing and incomplete values
* Standardizing city names and date formats
* Filtering out invalid records (e.g. negative fares or payments)
* Restricting analysis strictly to data between **June 2021 – December 2024**

All data cleaning logic is documented in:

```
/sql/01_data_cleaning.sql
```

---

## 📊 Analysis Approach

The analysis was performed entirely in **PostgreSQL**, using:

* Joins across multiple tables
* Aggregations and window functions
* Date-based filtering and grouping
* Ranking and performance metrics

Exploratory analysis and business-specific queries are documented in:

```
/sql/02_exploratory_analysis.sql
/sql/03_business_questions.sql
```

---

## 📈 Key Insights

Some of the insights derived include:

* Identification of the **top 10 longest rides** and their revenue contribution
* **Quarterly and YoY revenue growth** trends
* Driver performance consistency and earnings distribution
* Rider retention patterns from 2021 to 2024
* Payment behavior analysis, including non-cash usage
* Selection of drivers eligible for **performance bonuses**

Detailed findings and outputs are documented in the business report.

---

## 📄 Business Report

A full business analysis report containing:

* SQL outputs
* Tables and interpretations
* Business recommendations

can be found here:

```
/reports/HNG_Ride_Business_Analysis_Report.pdf
```

---

## 🛠️ Tools & Technologies

* **SQL (PostgreSQL)**
* Relational data modeling
* Business analytics & reporting

---

## ⚠️ Assumptions & Limitations

* Analysis is based on cleaned database tables, not raw CSV files
* Findings reflect historical data only and may not predict future performance
* Certain operational metrics were inferred based on available attributes

Detailed notes are documented in:

```
/notes/assumptions_and_limitations.md
```

---

## 👤 Author

**Phemelo Sebopelo**
Aspiring Data Analyst | SQL | Power BI | Business Analytics

