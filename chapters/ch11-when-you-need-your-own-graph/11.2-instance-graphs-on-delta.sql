-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 11.2, "Instance graphs on Delta"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE TABLE northwind_prod.graph_gold.nodes (
  id          STRING NOT NULL COMMENT 'Global ID, prefixed by type: CLM:88231, DRV:5521',
  node_type   STRING NOT NULL COMMENT 'Concept from the model: Customer, Claim, Driver, Vehicle, RepairShop',
  label       STRING          COMMENT 'Human-readable name',
  properties  VARIANT         COMMENT 'Type-specific attributes',
  source_ref  STRING          COMMENT 'Gold table or document this node came from',
  CONSTRAINT nodes_pk PRIMARY KEY (id)
);

CREATE TABLE northwind_prod.graph_gold.edges (
  src_id      STRING NOT NULL,
  src_type    STRING NOT NULL,
  dst_id      STRING NOT NULL,
  dst_type    STRING NOT NULL,
  edge_type   STRING NOT NULL COMMENT 'Relationship from the model: SIGNS, COVERS, INVOLVES, REPAIRED_BY',
  valid_from  TIMESTAMP,
  valid_to    TIMESTAMP       COMMENT 'NULL while the relationship is current',
  confidence  DOUBLE          COMMENT '1.0 for system facts; lower for extracted edges',
  provenance  STRING          COMMENT 'Pipeline, document or rule that produced the edge'
);
