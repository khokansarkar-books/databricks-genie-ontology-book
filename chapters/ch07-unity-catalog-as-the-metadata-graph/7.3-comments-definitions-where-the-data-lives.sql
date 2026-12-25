-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.3, "Comments and tags as semantic metadata", under "Comments: definitions where the data lives"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

COMMENT ON TABLE northwind_prod.sales_gold.contract IS
  'One row per signed lease agreement. A contract covers one or more vehicles
   for a fixed term. Live status follows rule R1 (see the Contract Page).';

ALTER TABLE northwind_prod.sales_gold.customer
  ALTER COLUMN is_test_account
  COMMENT 'TRUE for internal and test accounts. Exclude from all customer counts
           and revenue (rule R3).';
