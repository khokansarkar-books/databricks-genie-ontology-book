-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.6, "Hands-on: auditing Northwind's gold layer for Genie readiness" (part 1 of 4)
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE TABLE northwind_prod.sales_gold.invoice (
  invoice_id   STRING NOT NULL,
  contract_id  STRING NOT NULL,
  invoice_date DATE,
  amount_net   DECIMAL(12,2) COMMENT 'Invoiced amount net of credits, in GBP',
  CONSTRAINT invoice_pk PRIMARY KEY (invoice_id),
  CONSTRAINT invoice_contract_fk FOREIGN KEY (contract_id)
    REFERENCES northwind_prod.sales_gold.contract (contract_id)
);
