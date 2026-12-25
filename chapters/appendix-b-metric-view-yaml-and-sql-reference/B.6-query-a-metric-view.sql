-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section B.6, "Query a metric view"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

SELECT `<Field Name>`,
       MEASURE(`<Measure Name>`) AS <alias>
FROM <catalog>.<schema>.<metric_view_name>
WHERE `<Field Name>` >= <value>
GROUP BY ALL;
