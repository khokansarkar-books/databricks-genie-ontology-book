-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.6, "Hands-on: auditing Northwind's gold layer for Genie readiness" (part 4 of 4)
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

SELECT fk.table_name AS from_table,
       pk.table_name AS to_table,
       rc.constraint_name
FROM northwind_prod.information_schema.referential_constraints rc
JOIN northwind_prod.information_schema.table_constraints fk
  ON  fk.constraint_schema = rc.constraint_schema
  AND fk.constraint_name   = rc.constraint_name
JOIN northwind_prod.information_schema.table_constraints pk
  ON  pk.constraint_schema = rc.unique_constraint_schema
  AND pk.constraint_name   = rc.unique_constraint_name
WHERE fk.table_schema = 'sales_gold';
