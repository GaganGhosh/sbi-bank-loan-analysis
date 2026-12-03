# SBI Bank Loan Analysis

A SQL and Power BI portfolio project focused on analyzing loan applications, funded amounts, repayments, loan status, and portfolio distribution across borrower and loan attributes.

> **Data note:** The project files use the SBI name, but the supplied SQL script and Power BI report do not establish that the underlying records are official SBI internal data. Treat this as a portfolio analysis using the provided SBI-named dataset unless its provenance is independently verified.

## Project Overview

The project uses SQL to calculate loan portfolio metrics and segment-level summaries, then presents the analysis in an interactive Power BI report.

The analysis is intended to help explore:

- Loan application volume and monthly movement.
- Total loan amount funded and total amount received.
- Average interest rate and debt-to-income (DTI) ratio.
- Good-loan and bad-loan segments based on the SQL status definitions.
- Loan performance by status.
- Portfolio distribution by state, loan term, employee length, loan purpose, and home ownership.
- Loan-level records for detailed review.

## Business Problem

A lending portfolio needs a consolidated view of loan origination, funding, repayments, and loan status. Without consistent KPIs and segment-level reporting, it can be difficult to understand the scale and composition of the portfolio, compare good and bad loan segments, monitor changes over time, and identify which borrower or loan characteristics account for higher application and funding volumes.

This project addresses that need through SQL-based analysis and a three-page Power BI report.

## Project Objectives

1. Calculate total loan applications.
2. Measure total funded amount and total amount received.
3. Calculate average interest rate and average DTI.
4. Compare month-to-date (MTD) and previous-month-to-date (PMTD) measures where implemented in the SQL script.
5. Classify loans as good or bad using the supplied SQL status rules.
6. Analyze loan performance by loan status.
7. Review application and financial totals by state, term, employee length, purpose, and home ownership.
8. Provide loan-level details for further investigation.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL / SQL | Table definition, aggregations, KPI calculations, and segmentation queries |
| Microsoft Power BI | Interactive report and visual analysis |

## Dataset & Data Model

The supplied SQL script defines a table named `SBI` with `loan_id` as its primary key.

### Fields in the SQL table

| Category | Fields |
|---|---|
| Identifiers | `loan_id`, `member_id` |
| Borrower / profile | `address_state`, `application_type`, `emp_length`, `emp_title`, `home_ownership` |
| Loan attributes | `grade`, `sub_grade`, `purpose`, `term`, `loan_product`, `loan_status` |
| Dates | `issue_date`, `last_credit_pull_date`, `last_payment_date`, `next_payment_date` |
| Credit / verification | `cibil_score`, `dti`, `total_acc`, `verification_status` |
| Financial | `annual_income`, `installment`, `int_rate`, `loan_amount`, `total_payment` |

**Dataset limitations:** The supplied files do not establish the source provenance, total row count, full date range, currency convention, or data-cleaning rules. Confirm these from the original dataset before publishing quantitative findings.

## Key Metrics

The following definitions reflect the supplied SQL logic:

| Metric | Definition |
|---|---|
| Total Loan Applications | Count of records in `SBI` |
| Total Funded Amount | Sum of `loan_amount` |
| Total Amount Received | Sum of `total_payment` |
| Average Interest Rate | Average of `int_rate` multiplied by 100 |
| Average DTI | Average of `dti` multiplied by 100 |
| Good Loans | `loan_status` is `Fully Paid` or `Current` |
| Bad Loans | `loan_status` is `Charged Off` |
| Good Loan Applications | Count of records classified as good loans |
| Bad Loan Applications | Count of records classified as bad loans |

The SQL script applies December 2026 as MTD for several calculations and November as PMTD in some queries. The date filters are not fully consistent across all queries; see **Validation Notes** before using these measures for business conclusions.

## SQL Analysis

The supplied SQL script contains a table definition and 30 numbered analytical query sections. The analysis covers:

### 1. Portfolio KPIs
- Total loan applications.
- MTD and PMTD application counts.
- Total funded amount and amount received.
- MTD and PMTD funded amount and amount received.
- Average interest rate and DTI, including selected MTD comparisons.

### 2. Good Loan Analysis
- Good loan percentage.
- Good loan application count.
- Good loan funded amount.
- Good loan amount received.

Good loans are defined in the script as loans with status `Fully Paid` or `Current`.

### 3. Bad Loan Analysis
- Bad loan percentage.
- Bad loan application count.
- Bad loan funded amount.
- Bad loan amount received.

Bad loans are defined in the script as loans with status `Charged Off`.

### 4. Loan Status Analysis
- Application count by loan status.
- Total amount received by status.
- Total funded amount by status.
- Average interest rate and DTI by status.
- MTD funded amount and amount received by status.

### 5. Portfolio Segmentation
- Monthly overview.
- State-wise overview.
- Loan-term analysis.
- Employee-length analysis.
- Loan-purpose analysis.
- Home-ownership analysis.

## Power BI Dashboard

The supplied Power BI report contains three pages: **Summary**, **Overview**, and **Details**.

### Page 1 — Summary
Provides a high-level view of the loan portfolio, including KPI cards, good/bad loan measures, loan-status reporting, and summary breakdowns.

### Page 2 — Overview
Explores portfolio trends and distribution using visuals such as a monthly trend, state map, loan-status / borrower segmentation charts, and category breakdowns.

### Page 3 — Details
Provides a detailed loan-level table and supporting filters to help inspect individual records behind the summary.

The report also includes slicers and page navigation. Refer to the `.pbix` file for the exact visual layout and interactive behavior.

## Repository Structure

A suggested GitHub repository layout:

```text
SBI-Bank-Loan-Analysis/
│
├── README.md
│
├── Problem-Statement/
│   └── SBI_Bank_Loan_Analysis_Problem_Statement.pdf
│
├── SQL/
│   └── SQL_Project.sql
│
├── Power-BI/
│   └── SBI_Bank_Loan_Analysis.pbix
│
├── Dataset/
│   └── (Add source dataset files if permitted)
│
└── Screenshots/
    ├── Summary.png
    ├── Overview.png
    └── Details.png
```

Update the filenames and folders to match the files actually uploaded to your repository. Do not upload confidential or restricted source data.

## How to Use

1. Download or clone this repository.
2. Open the SQL script in a PostgreSQL-compatible SQL editor.
3. Load the source dataset into a table matching the `SBI` schema, or adapt the table definition to the actual source file.
4. Review and resolve the SQL validation issues listed below before executing the full script.
5. Open the Power BI `.pbix` file in Power BI Desktop.
6. If prompted, reconnect or update the dataset source and refresh the model.
7. Use the Summary, Overview, and Details pages to explore the portfolio.

## Validation Notes & Known SQL Issues

The supplied SQL file should be validated before the results are treated as final:

1. **Bad-loan percentage uses an undefined column:** The table defines `loan_id`, but the bad-loan percentage query counts `id`. Replace `id` with `loan_id` after confirming the intended record key.
2. **SQL dialect inconsistency:** The script uses PostgreSQL-style `EXTRACT()` and `TO_CHAR()`, but also uses `MONTH(issue_date)`. `MONTH()` is not PostgreSQL syntax; use a consistent PostgreSQL expression.
3. **Year filter inconsistency:** The MTD application query filters both month and year (December 2026), while several other MTD queries filter only by month. Add the year condition if the intended reporting period is December 2026.
4. **PMTD application query:** The November application query filters by month only and does not specify a year.
5. **MTD / PMTD DTI coverage:** An MTD average DTI query is present, but a corresponding PMTD average DTI query is not included in the supplied script.
6. **Percentage scaling:** The script multiplies average `int_rate` and `dti` by 100. Confirm whether the source values are stored as fractions or already as percentage values to avoid incorrect scaling.
7. **Date coverage and month grouping:** The monthly overview groups by month number and month name. If the dataset spans multiple years, group by year as well to avoid combining the same month across different years.
8. **Power BI measure validation:** Reconcile the DAX measures and filters with the SQL definitions. The report structure confirms the three page names, but the supplied inspection does not independently validate every measure's calculation.
9. **Data quality checks:** Confirm duplicates, missing values, valid date ranges, data types, currency units, and the source dataset's provenance before interpreting the results.

## Expected Outcome

The project provides a consolidated view of loan applications, funding, repayments, loan-status distribution, and portfolio segments. It supports exploratory portfolio monitoring and detailed review of loan records.

This analysis is **not** a credit approval model and does not establish causal drivers of default. Any risk-related conclusion should be supported by further validation and appropriate analysis.

## Disclaimer

This is an independent portfolio project created for learning and demonstration. The project name and field labels do not imply endorsement by, partnership with, or access to confidential systems of State Bank of India. Confirm dataset licensing and provenance before public distribution.
