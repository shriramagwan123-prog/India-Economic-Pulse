# India's Economic Pulse: Macroeconomic Intelligence Dashboard

An end-to-end macroeconomic data pipeline, interactive Power BI dashboard, and research brief tracking India's quarterly GDP growth, monthly CPI inflation (Rural, Urban, and Combined), and Reserve Bank of India (RBI) monetary policy cycle using official government and central bank datasets.

> **Read the Full Analysis:** [Macroeconomic Research Brief (PDF)](reports/India_Macro_Research_Brief.pdf) — *Growth Resilience vs. Inflationary Pressure (December 2026)*

![Dashboard Preview](dashboard/dashboard_preview.png)

## Key Economic Findings

* **Resilient Growth & Rising Economy-Wide Prices:** Real GDP held firm at **7.92% YoY** in Q2 FY2026–27, while Nominal GDP accelerated to **12.49% YoY**. The resulting **GDP Deflator Proxy** (`Nominal − Real`) surged from **0.27%–1.20%** across FY2025–26 to **2.51%** (Q1 FY2026–27) and **4.57%** (Q2 FY2026–27).
* **Rural-Led Inflation Breach:** Headline (Combined) CPI climbed steadily from **2.74%** (Jan 2026) to **6.17%** (Nov 2026), crossing the RBI's **6.0%** upper limit in October (**6.09%**) and November. Rural and Urban inflation started nearly flat (**2.73%** vs. **2.75%**, **−2 bps**), before Rural CPI (**6.74%**) opened a **+128 bps** spread over Urban CPI (**5.46%**) by November.
* **Negative Real Policy Rates & RBI Pivot:** With the Repo Rate held at **5.25%** through Q3 2026, the ex-post **Real Policy Rate** (`Repo − Headline CPI`) compressed from **+2.51%** (Jan 2026) to **−0.29%** (Sep 2026) and **−0.84%** (Oct 2026), prompting the MPC to reverse its 2025 easing cycle with **+75 bps** of cumulative hikes across October and December 2026 (to **6.00%**, effective Dec 4, 2026).

| Indicator | Latest Reading | Comparison / Trend |
| :--- | :---: | :--- |
| **Real GDP Growth (YoY)** | **7.92%** (Q2 FY26–27) | Nominal GDP: 12.49% YoY |
| **GDP Deflator Proxy** | **4.57%** (Q2 FY26–27) | Up from 0.27%–1.20% in FY25–26 |
| **Headline CPI Inflation** | **6.17%** (Nov 2026) | Rural: 6.74% · Urban: 5.46% (**+128 bps** spread) |
| **RBI Repo Rate** | **6.00%** (Dec 4, 2026) | Up +75 bps from 5.25% (Nov RPR: **−0.67%** at 5.50%) |

## Data Sources
* **Quarterly GDP (2022–23 Base Year):** Ministry of Statistics and Programme Implementation (MoSPI)
* **Monthly CPI Inflation (2024 Base Year):** Ministry of Statistics and Programme Implementation (MoSPI)
* **Monetary Policy Rates & Reserve Requirements (Repo, SDF, MSF, CRR, SLR):** Reserve Bank of India (RBI)

## Tech Stack
* **Data Cleaning & Macro Analysis:** Python (`pandas`, `matplotlib`, `openpyxl`), Jupyter Notebooks (`merge_asof` time-series joins)
* **Database & Querying:** SQLite (`sqlite3`), SQL
* **Visualization & Modeling:** Power BI Desktop, DAX

## Project Structure
```text
India-Economic-Pulse/
├── data/
│   ├── raw/                             # Official MoSPI & RBI Excel downloads
│   └── processed/                       # Cleaned CSVs + india_economic_pulse.db (SQLite)
├── notebooks/
│   ├── 01_gdp_data_exploration.ipynb
│   ├── 02_cpi_data_exploration.ipynb
│   ├── 03_rbi_repo_rate.ipynb
│   ├── 04_sql_analysis.ipynb
│   └── 05_macro_analysis.ipynb          # Deflator proxy, Rural–Urban spread & Real Policy Rate
├── sql/
│   └── economic_analysis.sql            # Analytical queries on GDP, CPI, and RBI cycles
├── dashboard/
│   ├── India_Economic_Pulse.pbix
│   └── dashboard_preview.png
├── reports/
│   └── India_Macro_Research_Brief.pdf   # 3-page Macroeconomic Research Brief
└── README.md
```

## How to Run Locally
1. Clone this repository and set up a Python virtual environment with `pandas`, `matplotlib`, and `openpyxl`.
2. Run notebooks `01` through `05` in order to reproduce the cleaned CSVs, rebuild `data/processed/india_economic_pulse.db`, and regenerate the macroeconomic tables.
3. Open `dashboard/India_Economic_Pulse.pbix` in Power BI Desktop to explore the interactive report.
4. View the full write-up in `reports/India_Macro_Research_Brief.pdf`.
