# 🛡️ AML & Liquidity Risk Analysis System

## 📝 Overview

This project focuses on detecting suspicious financial behavior and analyzing liquidity risk using **SQL**, **Python**,**Excel** and **Power BI**. The system simulates how financial institutions monitor transaction activity to detect potential money laundering patterns and evaluate banking liquidity stability.

### 🎯 Project Goals

* **Identify** suspicious financial activities and transaction anomalies.
* **Detect** rapid transfers, circular money flows, and structuring behavior.
* **Analyze** liquidity pressure across banking networks.
* **Monitor** high-risk accounts and unusual behavioral patterns.

---

## 📊 Dataset Description

The analysis is based on a simulated banking transaction dataset containing:

* **Accounts:** Sender and receiver account information.
* **Banks:** Source and destination banking institutions.
* **Transactions:** Transaction timestamps, payment amounts, and transfer details.
* **Financial Activity:** Inflow, outflow, and account behavior indicators.

---

## 🛠️ Technologies Used

* **Python (Pandas):** Data cleaning and preprocessing.
* **SQL Server:** Financial investigations and risk analysis.
* **Power BI:** Interactive dashboard development and visualization.
* **DAX:** Dynamic calculations and risk metrics.

---

## ⚙️ Project Workflow

### 1. Data Cleaning & Preprocessing (Python) 🐍

The raw AML dataset was prepared using **Pandas** to ensure high-quality analysis:

* Cleaned and standardized column names.
* Converted timestamps into datetime format.
* Removed duplicate records.
* Performed exploratory data analysis.
* Exported the cleaned dataset for SQL analysis.

---

### 2. SQL Investigation Reports 🔍

Several SQL analytical queries were developed to detect suspicious financial behavior:

#### 🔹
Rapid Transfers

Detects accounts rapidly transferring funds across multiple banks using:

* `LAG()`
* `DATEDIFF()`
* Window Functions

#### 🔹 Behavioral Risk Analysis

Flags accounts with unusually high activity compared to bank averages using:

* `CTEs`
* Aggregations
* Risk Ratio calculations

#### 🔹 Liquidity Risk Detection

Analyzes banking liquidity pressure using:

* `UNION ALL`
* Net Flow calculations
* Liquidity classification models

#### 🔹 Dormant Account Reactivation

Identifies inactive accounts that suddenly become active through:

* Time-gap analysis
* Transaction frequency monitoring

#### 🔹 Circular Money Movement

Tracks suspicious circular transaction behavior using:

* Self Joins
* Transaction tracing logic

#### 🔹 Structuring (Smurfing)

Detects split transactions designed to avoid reporting thresholds using:

* `SUM() OVER()`
* Running totals
* Daily aggregation analysis

---

## 📈 Power BI Dashboard

An interactive AML monitoring dashboard was developed to visualize:

* High-risk accounts and suspicious activity
* Circular money movement patterns
* Liquidity risk across banking networks
* Behavioral risk profiling
* Inflow vs Outflow analysis
* AML risk distribution and alert monitoring

---

## 💡 Key SQL Concepts Applied

`CTEs` • `Window Functions` • `LAG()` • `SUM() OVER()` • `CASE WHEN` • `Self Joins` • `Risk Scoring` • `Aggregations`

---


---

## 👤 Author

**Jana Abdullah Al-Aryani**
Computer Science Student | Data Analytics & Business Intelligence Enthusiast
