# Multi-Asset Financial Portfolio Risk-Return SQL & Power BI Project

## Project Overview
This project constructs an end-to-end data pipeline within SQL Server to ingest, clean, and extract risk-return metrics for a multi-asset portfolio consisting of Coca-Cola, Toyota, Intel, and BMW, spanning up to 40+ years of daily historical market data.

## Core Technical Architecture
* **Data Ingestion & Transformation:** Handled data formatting anomalies across source flat files by staging data using flexible `VARCHAR` schemas to ensure seamless ingestion, subsequently parsing types systematically into structured formats (`DATE`, `DECIMAL`).
* **Unified Database Views:** Consolidated independent asset tables via explicit `UNION ALL` statements encased in a single virtual view (`v_PortfolioMaster`) to serve as a single source of truth.
* **Advanced Analytical SQL:** Applied Common Table Expressions (CTEs) and Window Functions (`LAG`) to isolate consecutive close-to-close price movements while preserving sequence across distinct assets.

## Financial Metrics & Analytics Summary
The data pipeline successfully processed and aggregated the historical market entries into the following high-level executive dashboard:

| Asset Name | Total Active Days | Min Price ($) | Max Price ($) | Avg Daily Return (%) | Volatility / Risk (%) | Best Single Day (%) | Worst Single Day (%) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Intel** | 11,288 | 0.12 | 62.08 | **0.0738%** | **2.52%** | +26.38% | -26.06% |
| **Coca-Cola** | 11,614 | 0.17 | 74.81 | **0.0620%** | **1.45%** | +19.67% | -24.69% |
| **Toyota** | 11,541 | 3.24 | 254.77 | **0.0528%** | **1.83%** | +19.35% | -16.52% |
| **BMW** | 7,495 | 17.04 | 122.60 | **0.0436%** | **2.12%** | +14.84% | -13.19% |

### Key Analytical Insights:
1. **Risk-Return Profile:** Intel delivered the highest average daily return ($0.0738\%$) but displayed the highest daily risk profile ($2.52\%$), validating standard financial risk-reward frameworks.
2. **Portfolio Defensive Anchors:** Coca-Cola demonstrated the most robust defensive behavior with the lowest historical daily volatility ($1.45\%$).

## How to Run the Pipeline
1. Clone this repository.
2. Target your local instance database environment.
3. Execute `portfolio_analysis.sql` to instantiate the underlying view and populate the analytical summaries.


![Multi-Asset Financial Portfolio Dashboard](Screenshot%202026-06-13%20104827.png)
