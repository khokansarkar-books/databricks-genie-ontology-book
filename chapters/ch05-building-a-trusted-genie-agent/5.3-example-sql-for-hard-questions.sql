-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 5.3, "Teaching Genie: expressions, examples, functions and text", under "Example SQL for hard questions"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

-- Title: How did electric van utilisation compare with diesel vans in a region last quarter?
SELECT fuel_type,
       MEASURE(utilisation) AS utilisation
FROM   northwind_prod.fleet_gold.fleet_utilisation_mv
WHERE  region = :region
  AND  vehicle_type = 'Van'
  AND  quarter = date_trunc('QUARTER', add_months(current_date(), -3))
GROUP BY fuel_type;
