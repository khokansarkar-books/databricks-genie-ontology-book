-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 9.3, "Extracting rules with AI Functions", under "Step 1: parse the document"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE TABLE northwind_prod.policy_silver.policy_parsed AS
SELECT path,
       ai_parse_document(content) AS parsed
FROM READ_FILES('/Volumes/northwind_prod/policy_bronze/policies/',
                format => 'binaryFile');
