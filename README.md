# E-commerce Sales Analysis

Analysis of UK online retail transactions (Dec 2010 – Dec 2011) using PostgreSQL and Python.

## Overview
This project walks through a full data analysis workflow on the [UCI Online Retail dataset](https://archive.ics.uci.edu/dataset/352/online+retail) (541,909 raw records). The goal is to clean messy transactional data, calculate core sales metrics, and answer practical business questions:
- How did monthly revenue change over the year, and when did sales peak?
- Which products and countries generate the most revenue?
- Who are the top customers by spend, and what is the average order value?
- How frequent are order cancellations and returns?

## Tech Stack
- **Database & SQL:** PostgreSQL 19, pgAdmin 4, VS Code (SQLTools)
- **Analysis & Visualization:** Python, Pandas, Matplotlib, Jupyter Notebook

## Repository Structure
- `data/` — raw dataset (`Online Retail.xlsx`)
- `sql/` — schema, exploration, cleaning, and analysis queries
- `scripts/` — load the Excel file into PostgreSQL
- `notebooks/` — exploratory analysis and charts in Jupyter (`exploratory_analysis.ipynb`)
- `reports/` — exported figures and final summary

## Setup
1. Create a PostgreSQL database named `ecommerce`.
2. Install Python packages: `pip install -r requirements.txt`
3. Set the database password in the environment, then load the raw table:

```powershell
$env:PGPASSWORD = "your_password"
python scripts/load_raw.py
```

4. Run `sql/02_cleaning.sql` to rebuild the cleaned table and analysis views.
5. Run `sql/03_analysis.sql` for the sales questions.

The loader reads the `.xlsx` file directly. That keeps product names with quote marks, for example `LETTER "D" BLING KEY RING`.

## Cleaning rules
- Exact duplicate rows are removed.
- Sales advice uses only real product sales: `quantity > 0` and `unit_price > 0`.
- Non-products are excluded from sales: `C2` carriage, `POST`/`DOT` postage, `M`/`m` manual entries, `BANK CHARGES`, `AMAZONFEE`, `B` bad debt, `S` samples, `D` discount, `CRUK` commission, and `gift_%` vouchers.
- Rows with missing `customer_id` stay in sales totals, but they are left out of customer analysis.
- Cancelled invoices (`C...`) are kept separately and are not mixed into sales revenue.

## Status
SQL cleaning and analysis queries are ready. Charts and the written summary are next.
