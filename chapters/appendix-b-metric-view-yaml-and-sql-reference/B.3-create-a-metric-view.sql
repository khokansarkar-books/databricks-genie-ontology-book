-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section B.3, "Create a metric view"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE VIEW <catalog>.<schema>.<metric_view_name>
WITH METRICS LANGUAGE YAML AS
$$
  version: 1.1
  comment: "<what it measures, rule references, owner>"
  source: <catalog>.<schema>.<fact_table>
  joins:
    - name: <dimension_alias>
      source: <catalog>.<schema>.<dimension_table>
      'on': source.<key> = <dimension_alias>.<key>
  filter: <boolean expression, such as NOT customer.is_test_account>
  fields:
    - name: <Field Name>
      expr: <SQL expression>
      display_name: '<Friendly Name>'
      synonyms: ['<word>', '<word>']
  measures:
    - name: <Measure Name>
      expr: <aggregate expression, such as SUM(source.amount_net)>
      comment: "<definition>"
      synonyms: ['<word>', '<word>']
      format:
        type: currency
        currency_code: GBP
$$;
