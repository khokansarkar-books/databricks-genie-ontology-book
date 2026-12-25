-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 5.3, "Teaching Genie: expressions, examples, functions and text", under "SQL functions for logic you want to hide or reuse"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE FUNCTION northwind_prod.sales_gold.active_customer_list(as_of DATE)
RETURNS TABLE (customer_id STRING, region STRING)
COMMENT 'Active customers under rule R2. Owner: Finance.'
RETURN
  SELECT c.customer_id, c.region_id
  FROM   northwind_prod.sales_gold.customer_activity_daily c
  WHERE  c.snapshot_date = as_of
    AND  c.is_active
    AND  NOT c.is_test_account;
