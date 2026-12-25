-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.3, "Comments and tags as semantic metadata", under "Tags: classifications Genie and policies can use"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

ALTER TABLE northwind_prod.sales_gold.contract
  SET TAGS ('domain' = 'sales', 'concept' = 'Contract', 'layer' = 'gold');

ALTER TABLE northwind_prod.sales_gold.customer
  ALTER COLUMN tax_id SET TAGS ('pii' = 'true');
