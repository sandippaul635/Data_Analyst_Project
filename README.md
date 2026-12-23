[8:03 pm, 23/12/2026] S A N D I P: Mitali8350
[11:01 pm, 23/12/2026] S A N D I P: # MySQL Layoffs Data Analysis

Two-part SQL project on a global layoffs dataset, done in MySQL Workbench.

## Part 1: Data Cleaning
File: Layoffs_data_Cleaning.Sql.sql
- Worked on a staging copy so the raw data stays untouched
- Removed duplicates using ROW_NUMBER() and CTEs
- Standardized data (industry names, countries, date format)
- Handled NULL and blank values
- Dropped unusable rows and helper columns

## Part 2: Exploratory Data Analysis
File: Exploratory Data Analysis Project.sql
- Explored layoffs by company, industry, country, and year
- Ranked companies by total layoffs using window functions
- Calculated rolling totals by month

## Tools
MySQL, MySQL Workbench
