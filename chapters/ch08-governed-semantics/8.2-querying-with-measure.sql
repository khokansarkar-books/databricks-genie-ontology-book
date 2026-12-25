-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 8.2, "Metric views: KPIs as governed objects", under "Querying with MEASURE()"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

SELECT `Invoice Month`, `Region`,
       MEASURE(`Contract Revenue`)     AS contract_revenue,
       MEASURE(`Revenue per Contract`) AS revenue_per_contract
FROM northwind_prod.sales_gold.contract_revenue
WHERE `Invoice Month` >= DATE'2026-07-01'
GROUP BY ALL;
