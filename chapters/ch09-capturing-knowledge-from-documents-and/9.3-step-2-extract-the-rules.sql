-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 9.3, "Extracting rules with AI Functions", under "Step 2: extract the rules"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE TABLE northwind_prod.policy_silver.lease_rules_extracted AS
SELECT path,
       ai_extract(
         parsed,
         '{
           "min_term_months":                 {"type": "integer", "description": "Minimum lease term before early termination is allowed"},
           "early_termination_fee_payments":  {"type": "number",  "description": "Fee for early termination, in monthly payments"},
           "annual_mileage_limit_km":         {"type": "integer"},
           "excess_mileage_rate_gbp_per_km":  {"type": "number"},
           "policy_effective_date":           {"type": "string",  "description": "Date the policy takes effect, as YYYY-MM-DD"}
         }',
         options => map('version', '2.1',
                        'enableCitations', 'true',
                        'enableConfidenceScores', 'true')
       ) AS extracted
FROM northwind_prod.policy_silver.policy_parsed;
