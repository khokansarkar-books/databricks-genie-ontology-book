-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 10.6, "Hands-on: a claims-investigation agent that calls Genie" (part 1 of 2)
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE FUNCTION northwind_prod.service_gold.linked_claims(p_claim_id STRING)
RETURNS TABLE (linked_claim_id STRING, shared_entity STRING, entity_type STRING)
COMMENT 'Other claims that share a driver, vehicle or repair shop with the given claim.'
RETURN
  SELECT DISTINCT e2.src_id, e1.dst_id, e1.dst_type
  FROM northwind_prod.graph_gold.edges e1
  JOIN northwind_prod.graph_gold.edges e2
    ON  e2.dst_id = e1.dst_id
   AND e2.src_type = 'Claim'
  WHERE e1.src_id   = p_claim_id
    AND e1.src_type = 'Claim'
    AND e1.dst_type IN ('Driver', 'Vehicle', 'RepairShop')
    AND e2.src_id  <> p_claim_id;
