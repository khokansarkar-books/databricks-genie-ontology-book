-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 8.2, "Metric views: KPIs as governed objects", under "Northwind's contract revenue metric view"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE OR REPLACE VIEW northwind_prod.sales_gold.contract_revenue
WITH METRICS LANGUAGE YAML AS
$$
  version: 1.1
  comment: "Contract revenue: invoiced amounts net of credits, by month of service (rule R4).
            Excludes internal and test accounts (rule R3). Owner: Finance."
  source: northwind_prod.sales_gold.invoice
  joins:
    - name: contract
      source: northwind_prod.sales_gold.contract
      'on': source.contract_id = contract.contract_id
      joins:
        - name: customer
          source: northwind_prod.sales_gold.customer
          'on': contract.customer_id = customer.customer_id
  filter: NOT customer.is_test_account
  fields:
    - name: Invoice Month
      expr: DATE_TRUNC('MONTH', source.invoice_date)
    - name: Region
      expr: customer.region_id
  measures:
    - name: Contract Revenue
      expr: SUM(source.amount_net)
      comment: "Invoiced amount net of credits, in GBP"
    - name: Invoiced Contracts
      expr: COUNT(DISTINCT source.contract_id)
    - name: Revenue per Contract
      expr: SUM(source.amount_net) / COUNT(DISTINCT source.contract_id)
$$;
