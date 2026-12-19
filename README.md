#  U.S. Air Force Prime Contract Spending Analysis - FY2026

Using fiscal year 2026 data, conclusions from USAF public spending records are explored. This analysis seeks to conclude which vendors received the most funds, when the funds were allocated throughout the year, and how the awards have been contracted out to corporations. Python was used to establish a local SQLite connection. Data was manipulated using Pandas and SQL. Data was visualized with Seaborn and Matplotlib.

---

## Executive Summary & Key Findings

* **Takeaway 1:** Two contractors alone (Boeing and Lockheed Martin) received **39.6% (\$208.7B)** of top-contractor funds.
* **Takeaway 2:** Approximately **57.7% (\$303.6B)** of the yearly budget was obligated in July and August.
* **Takeaway 3:** High-risk contracts accounted for the largest share of spending despite representing only **~11%** of FY2026 awards.

![Key Finding Chart](images/01_top5_contractors.png?v=2)

---

## Data Source & Scope

* **Source:** [USAspending.gov Prime Award Summaries](https://usaspending.gov/search)
* **Timeframe:** October 1, 2025 – September 30, 2026 (FY2026)
* **Records Analyzed:** 48,743 prime contract award records
* **Key Fields Used:** `total_obligated_amount`, `award_latest_action_date`, `recipient_parent_name`, `type_of_contract_pricing`

---

## Methodology & Workflow

1. **Data Ingestion & Storage:** Filtered raw CSV exports and loaded cleaned tables into a local `SQLite` database (`data/processed/usaf_prime_awards_fy2026.db`) for repeatable querying.
2. **SQL Aggregation:** Wrote modular `.sql` scripts to aggregate total obligations by parent company, fiscal month, and contract type.
3. **Visualization & Analysis:** Queried the database inside a Jupyter Notebook using `pandas` and `sqlite3`, building publication-ready charts with `seaborn` and `matplotlib`.

---

## Repository Structure

```text
├── data/
│   ├── raw/                  # Original unmodified CSV files
│   └── processed/            # Cleaned SQLite database & transformed files
├── images/                   # Exported high-resolution charts used in README
│   ├── 01_top_contractors.png
│   ├── 02_spending_by_month.png
│   └── 03_contract_risk.png
├── notebooks/
│   └── usaf_fy2026_analysis.ipynb # Main narrative analysis notebook
├── sql/
│   ├── 01_top_contractors.sql
│   ├── 02_spending_by_month.sql
│   └── 03_contract_risk.sql
├── .gitignore
├── README.md
└── requirements.txt
```

---

## How to Reproduce This Project

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd USAF_FY2026_Analysis
   ```

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Download the data:**
   * Download data from [USAspending](https://usaspending.gov/search) and place it in `data/raw/`.

4. **Run the notebook:**
   * Launch JupyterLab (`jupyter lab`), open `notebooks/usaf_fy2026_analysis.ipynb`, and select **Kernel → Restart Kernel and Run All Cells**.

---

## Limitations & Next Steps

* **Limitations:** Subcontracting allocations and de-obligations were not included.
* **Next Steps:** Explore what kind of contracts were granted in July/August and to which vendors. Compare FY2026 to previous years (FY2025/FY2024).
