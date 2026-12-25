-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 11.6, "Hands-on: Northwind's fraud-ring detection" (part 2 of 2)
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

SELECT cc.component,
       COUNT_IF(cc.node_type = 'Claim')                    AS claims,
       COUNT_IF(cc.node_type IN ('Driver', 'RepairShop'))  AS shared_entities,
       datediff(MAX(n.properties:incident_date::date),
                MIN(n.properties:incident_date::date))      AS span_days
FROM northwind_prod.graph_gold.claim_components cc
JOIN northwind_prod.graph_gold.nodes n ON n.id = cc.id
GROUP BY cc.component
HAVING claims >= 3
ORDER BY span_days ASC, claims DESC;
