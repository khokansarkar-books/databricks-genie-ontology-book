# Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
# Section 11.6, "Hands-on: Northwind's fraud-ring detection" (part 1 of 2)
# As printed in the book. Corrections, if any, are listed in ERRATA.md.

from graphframes import GraphFrame
spark.sparkContext.setCheckpointDir("/Volumes/northwind_prod/graph_gold/checkpoints")

v = (spark.table("northwind_prod.graph_gold.nodes")
          .where("node_type IN ('Claim', 'Driver', 'RepairShop')"))
e = (spark.table("northwind_prod.graph_gold.edges")
          .where("edge_type IN ('INVOLVES', 'REPAIRED_BY') AND confidence >= 0.8")
          .selectExpr("src_id AS src", "dst_id AS dst", "edge_type"))

cc = GraphFrame(v, e).connectedComponents()
(cc.select("id", "node_type", "component")
   .write.mode("overwrite")
   .saveAsTable("northwind_prod.graph_gold.claim_components"))
