-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 11.2, "Instance graphs on Delta", under "Variable paths: recursive CTEs"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

WITH RECURSIVE
undirected AS (
  SELECT src_id AS node, dst_id AS nbr FROM northwind_prod.graph_gold.edges
  UNION ALL
  SELECT dst_id, src_id FROM northwind_prod.graph_gold.edges
),
walk (node, path, depth) MAX RECURSION LEVEL 10 AS (
  SELECT 'CLM:88231', array('CLM:88231'), 0
  UNION ALL
  SELECT u.nbr, array_append(w.path, u.nbr), w.depth + 1
  FROM walk w JOIN undirected u ON u.node = w.node
  WHERE w.depth < 4 AND NOT array_contains(w.path, u.nbr)
)
SELECT DISTINCT node, depth FROM walk ORDER BY depth;
