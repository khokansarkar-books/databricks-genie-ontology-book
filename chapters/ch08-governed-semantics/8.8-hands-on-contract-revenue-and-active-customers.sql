-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 8.8, "Hands-on: contract revenue and active customers for Northwind"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE TABLE northwind_prod.sales_gold.customer_activity_daily AS
SELECT d.snapshot_date, c.customer_id, c.region_id,
       EXISTS (
         SELECT 1
         FROM northwind_prod.sales_gold.contract k
         JOIN northwind_prod.sales_gold.invoice i USING (contract_id)
         WHERE k.customer_id = c.customer_id
           AND d.snapshot_date BETWEEN k.start_date AND k.end_date
           AND NOT k.is_suspended
           AND i.invoice_date >  d.snapshot_date - INTERVAL 90 DAYS
           AND i.invoice_date <= d.snapshot_date
       ) AS is_active,
       c.is_test_account
FROM northwind_prod.sales_gold.calendar d
CROSS JOIN northwind_prod.sales_gold.customer c;
