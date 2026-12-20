# sql-data-analysis

SQL practice queries on Microsoft's **AdventureWorks2022** sample database (SQL Server).
AdventureWorks2022 örnek veritabanı üzerinde SQL analiz sorguları.

## Files
| File | What it covers |
|---|---|
| `customer_spending_ranking.sql` | Top customers by total spend, `ROW_NUMBER()` ranking, top customer per city (`PARTITION BY`) |
| `employee_hire_dates.sql` | Hire year/month, years of service with `DATEDIFF`, `JOIN` with `Person`, `ISNULL` for active roles |
| `hr_basic_queries.sql` | `CONCAT`, filtering, subqueries (pay below average), `GROUP BY` hires per year, `LIKE`, `CASE` |
| `vendor_product_analysis.sql` | Active/preferred vendors, credit rating, lead times, product–vendor joins |

## Run
1. Install SQL Server (Express is free) and restore
   [AdventureWorks2022](https://learn.microsoft.com/sql/samples/adventureworks-install-configure).
2. Open a file in SSMS or Azure Data Studio and run it.

## Tools
SQL · Microsoft SQL Server · T-SQL window functions
