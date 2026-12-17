# Credit-Risk-Analysis-Python-SQL-PowerBI
End-to-end credit risk analysis using Python, SQL, and Power BI on 32.41K loan records. Cleaned outliers and duplicates in Pandas, built 10 SQL queries with CTEs and window functions, and designed an interactive dashboard.


An end-to-end analysis of **32,410+ loan records** to identify what drives borrower defaults and portfolio risk.

## Tools Used
* **Python (Pandas, NumPy):** Data cleaning and preprocessing
* **MySQL:** 10 SQL queries (CTEs, joins, window functions)
* **Power BI (DAX, Power Query):** Interactive dashboard

## What I Did
1. **Data Cleaning:** Removed extreme age/employment outliers, filled missing interest rates using the median by loan grade, dropped 165 duplicates, and added a `loan_id` column.
2. **SQL Analysis:** Analyzed default rates by loan grade, age group, loan purpose, home ownership, and prior default history.
3. **Dashboard:** Built KPI cards and visuals showing loan volume, average amounts, interest rates, and default distribution.

## Key Insights
* **Prior Defaults:** Borrowers with a past default are twice as likely to default again (**37.87%** vs. **18.44%**), even with similar incomes.
* **Home Ownership:** Renters (**31.62%**) default over 4x more often than homeowners (**7.49%**).
* **Loan Grades:** **Grade A** has the most loans (10,703), while **Grade G** has the fewest (64) but carries the highest risk and interest rates.
* **Top Exposure:** **Medical** loans have the highest total default amount (**$18.12M**), and **41.19%** of all loans exceed their grade's average debt-to-income ratio.
