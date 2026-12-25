# Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
# Section 11.3, "Adding Neo4j"
# As printed in the book. Corrections, if any, are listed in ERRATA.md.

conn = {"url": dbutils.secrets.get("neo4j", "url"),
        "authentication.basic.username": dbutils.secrets.get("neo4j", "user"),
        "authentication.basic.password": dbutils.secrets.get("neo4j", "password")}

claims = spark.sql("""SELECT id, label, properties:status::string AS status
                      FROM northwind_prod.graph_gold.nodes WHERE node_type = 'Claim'""")
(claims.write.format("org.neo4j.spark.DataSource").options(**conn)
   .mode("Overwrite")                 # merge on the key below
   .option("labels", ":Claim")
   .option("node.keys", "id")
   .save())
