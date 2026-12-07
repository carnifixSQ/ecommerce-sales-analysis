# E-commerce Sales Analysis

Analysis of UK online retail transactions (Dec 2010 – Dec 2011) using PostgreSQL and Python.

## Overview
This project walks through a full data analysis workflow on the [UCI Online Retail dataset](https://archive.ics.uci.edu/dataset/352/online+retail) (~541k raw records). The goal is to clean messy transactional data, calculate core sales metrics, and answer practical business questions:
- How did monthly revenue change over the year, and when did sales peak?
- Which products and countries generate the most revenue?
- Who are the top customers by spend, and what is the average order value?
- How frequent are order cancellations and returns?

## Tech Stack
- **Database & SQL:** PostgreSQL 19, pgAdmin 4, VS Code (SQLTools)
- **Analysis & Visualization:** Python, Pandas, Matplotlib, Jupyter Notebook

## Repository Structure
- `data/` — raw dataset (`raw/`) and cleaned tables (`processed/`)
- `sql/` — data exploration (`01_exploration.sql`), cleaning (`02_cleaning.sql`), and analysis queries (`03_analysis.sql`)
- `notebooks/` — exploratory analysis and charts in Jupyter (`exploratory_analysis.ipynb`)
- `reports/` — exported figures and final summary

## Status
Work in progress — deduplication and initial data quality checks are complete; data cleaning and visualization are next.
