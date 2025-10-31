# 🍽️ Zomato Data Analysis Project (Advanced)

This is an advanced end-to-end data analysis project built around a simulated Zomato orders dataset.

## Project Contents
- `data/zomato_orders_500.csv` : Simulated dataset with 500 records.
- `sql/create_table.sql` : Database schema for MySQL.
- `sql/data_cleaning.sql` : Example cleaning steps to run before analysis.
- `sql/advanced_queries.sql` : Ready-to-run SQL queries (monthly revenue, RFM, peak hours, RFM, etc.).
- `notebooks/analysis_plan.md` : Step-by-step analysis plan for Jupyter/Colab/Tableau.
- `project_summary.txt` : Short summary you can paste into resume / LinkedIn.

## How this helps your resume
- Shows full pipeline: data, cleaning, SQL analysis, business insights.
- Contains advanced analyses (RFM, cohort-like recency, delivery-time vs rating).
- Easy to fork and expand: add Tableau dashboards or Python notebooks.

## How to run
1. Clone or download this repo.
2. Import `data/zomato_orders_500.csv` into MySQL or load in pandas:
   ```python
   import pandas as pd
   df = pd.read_csv('data/zomato_orders_500.csv')
   ```
3. Run SQL scripts in order: `create_table.sql`, `data_cleaning.sql`, `advanced_queries.sql`.
4. Visualize results in Tableau / PowerBI / matplotlib / seaborn.

## Author
**Sanjeet Kumar** — Aspirant Data Analyst
