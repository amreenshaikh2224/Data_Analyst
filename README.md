# 🧹 Corporate Layoffs Data Quality Pipeline — SQL Data Cleaning Project

## Business Context
In volatile economic conditions, accurate layoff data is critical for 
workforce analysts, investors, and HR strategists to make informed 
decisions. Raw layoff datasets are often riddled with inconsistencies, 
duplicates, and missing values that render analysis unreliable.

This project builds a structured SQL data cleaning pipeline on a 
real-world corporate layoffs dataset — transforming messy, 
untrustworthy data into a clean, analysis-ready asset.

---

## Problem Statement
The raw layoffs dataset contained several data quality issues that 
would have produced misleading insights if analysed directly:
- **Duplicate records** inflating layoff counts across companies
- **Inconsistent industry labels** (e.g. "Crypto", "Crypto Currency", 
  "CryptoCurrency" representing the same sector)
- **Trailing punctuation in country names** causing grouping errors
- **Incorrect date formats** stored as text, blocking time-series analysis
- **Blank and NULL industry values** creating gaps in sector-level reporting
- **Rows with no quantitative data** adding noise without analytical value

---

## Solution — 4-Stage Data Cleaning Pipeline

### Stage 1: Duplicate Removal
- Created a staging table to preserve raw data integrity
- Applied `ROW_NUMBER()` with `PARTITION BY` across all key fields 
  to fingerprint each record
- Identified and deleted duplicate entries while retaining 
  one clean record per company event

### Stage 2: Data Standardisation
- Stripped leading/trailing whitespace from company names using `TRIM()`
- Standardised industry labels — collapsed all Crypto variants 
  into a single "Crypto" category
- Cleaned country name inconsistencies using `TRIM(TRAILING)`
  to remove erroneous punctuation (e.g. "United States.")
- Converted date column from text format to proper `DATE` type 
  using `STR_TO_DATE()` and `ALTER TABLE MODIFY COLUMN`

### Stage 3: NULL & Blank Value Treatment
- Converted blank industry strings to `NULL` for consistent handling
- Used a **self-join strategy** to intelligently populate missing 
  industry values — where a company appeared multiple times, 
  known industry values were propagated to NULL records
- Retained NULLs where no reliable source data existed, 
  avoiding assumptions that could corrupt analysis

### Stage 4: Irrelevant Data Removal
- Removed records where both `total_laid_off` and 
  `percentage_laid_off` were NULL — rows with no 
  quantitative value that would skew aggregate calculations
- Dropped the `row_num` helper column post-cleaning 
  to deliver a lean, clean final table

---

## Key Technical Decisions

| Decision | Rationale |
|---|---|
| Staging table before any edits | Preserve raw data — never destructively edit source |
| Self-join for NULL population | More reliable than deletion — recovers data intelligently |
| ROW_NUMBER() over GROUP BY for dedup | Allows precise row-level control over which record to keep |
| STR_TO_DATE() + ALTER COLUMN | Enables proper date arithmetic for time-series analysis |

---

## Tools & Skills Demonstrated
- **MySQL** — DDL, DML, Window Functions, CTEs, Joins, String Functions
- **Data Quality Management** — duplicate detection, standardisation, 
  NULL handling strategy
- **Pipeline Thinking** — staged approach with rollback safety
- **Business Judgement** — knowing when to impute vs when to delete

---

## Dataset
- **Source:** Real-world corporate layoffs data (2020–2023)
- **Fields:** Company, Location, Industry, Total Laid Off, 
  Percentage Laid Off, Date, Stage, Country, Funds Raised

---

## Files
| File | Description |
|---|---|
| `Data_Cleaning.sql` | Full cleaning pipeline — all 4 stages |
| `layoffs.csv` | Raw source dataset (pre-cleaning) |

---

## What This Enables
Once cleaned, this dataset is ready for:
- Trend analysis: which industries were hit hardest
- Time-series: layoff waves by quarter/year
- Geographic analysis: country and city-level impact
- Stage analysis: which funding stages saw most cuts

> 📊 See the companion project: **Layoffs Data Exploration in SQL** 
> for the analysis built on top of this cleaned dataset.

---

## Author
**Amreen Shaikh** — Data Analyst
[LinkedIn](https://www.linkedin.com/in/amreen-shaikh-787bab1ba/) | 
[GitHub](https://github.com/amreenshaikh2224)
