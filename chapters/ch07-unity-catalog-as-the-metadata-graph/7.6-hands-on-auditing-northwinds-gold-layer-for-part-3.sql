-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.6, "Hands-on: auditing Northwind's gold layer for Genie readiness" (part 3 of 4)
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

SELECT t.table_name,
       t.comment IS NULL      AS missing_comment,
       COUNT(tt.tag_name) = 0 AS missing_concept_tag
FROM northwind_prod.information_schema.tables t
LEFT JOIN northwind_prod.information_schema.table_tags tt
  ON  tt.schema_name = t.table_schema
  AND tt.table_name  = t.table_name
  AND tt.tag_name    = 'concept'
WHERE t.table_schema = 'sales_gold'
GROUP BY t.table_name, t.comment
HAVING missing_comment OR missing_concept_tag;
