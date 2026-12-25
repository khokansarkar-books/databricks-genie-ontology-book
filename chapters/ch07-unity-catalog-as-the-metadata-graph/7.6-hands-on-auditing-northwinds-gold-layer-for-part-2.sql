-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.6, "Hands-on: auditing Northwind's gold layer for Genie readiness" (part 2 of 4)
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

-- Duplicate primary keys
SELECT customer_id, COUNT(*) FROM northwind_prod.sales_gold.customer
GROUP BY customer_id HAVING COUNT(*) > 1;

-- Orphan foreign keys
SELECT c.contract_id FROM northwind_prod.sales_gold.contract c
LEFT ANTI JOIN northwind_prod.sales_gold.customer k USING (customer_id);
