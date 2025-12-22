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
Good catch — right now what you pasted has a **logical conflict**. You’re basically saying *“the raw datasets are not included”* **and** *“the raw CSV files are included”* at the same time. That’s what’s confusing you.

We’ll fix this cleanly and make it **professional, honest, and recruiter-safe**.

Below is the **final, corrected version** you should use. You can copy-paste this directly into your README.

---

## 🗂️ Data Description

The analysis was conducted using four relational datasets representing core ride-hailing operations:

* **drivers_clean**
  Driver information including city, ratings, and performance attributes.

* **riders_clean**
  Rider profiles and signup dates.

* **rides_clean**
  Ride-level data including distance, fare, timestamps, and ride status.

* **payments_clean**
  Payment transactions including method, amount, and payment date.

These datasets were loaded into PostgreSQL and transformed into clean, analysis-ready tables through SQL-based data cleaning and validation steps.

---

## 🗂️ Data Source & Usage

The datasets used in this project originate from a **publicly available internship-style case study** designed to simulate real-world ride-hailing business operations. The data represents **synthetic / simulated operational data** and was used strictly for **educational and portfolio purposes**.

The raw CSV files are included in the `/data` directory for transparency and reproducibility. All data cleaning, transformations, and business logic applied to the data are fully documented through SQL queries in the `/sql` directory.

> ⚠️ **Note:**
> While the dataset structure is shared across similar case studies, all analysis logic, SQL queries, insights, and interpretations in this repository are my own.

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

