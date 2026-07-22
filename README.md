# 📈 Multi-Asset Financial Portfolio Risk-Return Analysis (SQL & Power BI)

![SQL Server](https://img.shields.io/badge/SQL%20Server-Data%20Pipeline-CC2927?logo=microsoftsqlserver)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![License](https://img.shields.io/badge/License-MIT-green)

An end-to-end SQL data pipeline and Power BI dashboard analyzing the risk-return profile of a multi-asset portfolio — Coca-Cola, Toyota, Intel, and BMW — using over **40 years** of daily historical market data.

---

## 📌 Project Overview

This project builds a complete pipeline in **SQL Server** to ingest, clean, and transform raw historical stock data into structured, analysis-ready tables. The processed data is then used to calculate key risk-return metrics and visualize portfolio behavior in an executive-level **Power BI dashboard**.

**Objective:** Evaluate and compare the risk-return characteristics of four distinct assets to identify growth drivers versus defensive anchors within a diversified portfolio.

---

## 🏗️ Core Technical Architecture

### 1. Data Ingestion & Transformation
Raw source files contained formatting inconsistencies across assets. To handle this reliably:
- Data was first staged using flexible `VARCHAR` schemas to guarantee seamless ingestion regardless of source formatting.
- Fields were then systematically parsed and cast into structured types (`DATE`, `DECIMAL`) for accurate downstream analysis.

### 2. Unified Database View
- Individual asset tables were consolidated using `UNION ALL` statements into a single virtual view, **`v_PortfolioMaster`** — establishing one unified source of truth for all portfolio-level queries.

### 3. Advanced Analytical SQL
- **Common Table Expressions (CTEs)** and the **`LAG()` window function** were used to compute consecutive close-to-close price movements while preserving correct sequencing across each individual asset.

---

## 📊 Financial Metrics & Analytics Summary

| Asset | Total Active Days | Min Price ($) | Max Price ($) | Avg Daily Return (%) | Volatility / Risk (%) | Best Single Day (%) | Worst Single Day (%) |
|-------|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **Intel** | 11,288 | 0.12 | 62.08 | **0.0738%** | **2.52%** | +26.38% | −26.06% |
| **Coca-Cola** | 11,614 | 0.17 | 74.81 | **0.0620%** | **1.45%** | +19.67% | −24.69% |
| **Toyota** | 11,541 | 3.24 | 254.77 | **0.0528%** | **1.83%** | +19.35% | −16.52% |
| **BMW** | 7,495 | 17.04 | 122.60 | **0.0436%** | **2.12%** | +14.84% | −13.19% |

---

## 💡 Key Analytical Insights

- **Risk-Return Alignment:** Intel produced the highest average daily return (0.0738%) but also carried the highest volatility (2.52%) — consistent with standard risk-reward theory in finance.
- **Defensive Anchor:** Coca-Cola showed the most stable performance, posting the lowest historical volatility (1.45%) among all four assets, making it the portfolio's strongest defensive holding.
- **Balanced Performer:** Toyota offered a moderate risk-return balance, with solid returns and comparatively contained downside (−16.52% worst day).
- **Portfolio Implication:** Combining a high-volatility growth asset (Intel) with a low-volatility defensive asset (Coca-Cola) illustrates a practical diversification strategy for balancing upside potential with downside protection.

---

## 📷 Dashboard Preview

![Multi-Asset Financial Portfolio Dashboard](Screenshot%202026-06-13%20104827.png)

---

## 🛠️ Tech Stack

| Category | Tools |
|-----------|-------|
| Database | SQL Server |
| Query Techniques | CTEs, Window Functions (`LAG`), `UNION ALL` Views |
| Visualization | Power BI |

---

## 📂 Repository Structure

---

## 🚀 How to Run the Pipeline

1. Clone this repository:
```bash
   git clone https://github.com/roaa25/multi-asset-portfolio-risk-return.git
```
2. Point the connection settings to your local SQL Server instance.
3. Execute `portfolio_analysis.sql` to:
   - Stage and clean the raw data
   - Build the `v_PortfolioMaster` view
   - Populate the risk-return analytical summary tables
4. Open `portfolio_dashboard.pbix` in Power BI and refresh the data source to load the latest results.

---

## 📬 Contact

**Roaa Aljohani**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?logo=linkedin)](http://www.linkedin.com/in/roaa25)
[![Email](https://img.shields.io/badge/Email-Contact-red?logo=gmail)](mailto:aljohaniroaawork@gmail.com)

---

⭐ If you found this project useful, consider giving it a star!
