-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.4, "Lineage as provenance"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

WITH edges AS (
  SELECT DISTINCT source_table_full_name AS src,
                  target_table_full_name AS dst
  FROM system.access.table_lineage
  WHERE source_table_full_name IS NOT NULL
    AND target_table_full_name IS NOT NULL
    AND event_time > current_date() - INTERVAL 90 DAYS
)
SELECT e1.dst AS one_hop, e2.dst AS two_hops
FROM edges e1
LEFT JOIN edges e2 ON e2.src = e1.dst
WHERE e1.src = 'northwind_prod.sales_gold.customer';
