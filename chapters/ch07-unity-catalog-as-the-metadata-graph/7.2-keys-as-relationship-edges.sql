-- Databricks Genie & Ontology (January 2027 edition) by Khokan Sarkar
-- Section 7.2, "Keys as relationship edges"
-- As printed in the book. Corrections, if any, are listed in ERRATA.md.

CREATE TABLE northwind_prod.sales_gold.customer (
  customer_id     STRING NOT NULL COMMENT 'Northwind customer ID, one per legal entity',
  customer_name   STRING,
  tax_id          STRING,
  region_id       STRING,
  is_test_account BOOLEAN,
  CONSTRAINT customer_pk PRIMARY KEY (customer_id)
);

CREATE TABLE northwind_prod.sales_gold.contract (
  contract_id  STRING NOT NULL,
  customer_id  STRING NOT NULL,
  start_date   DATE,
  end_date     DATE,
  is_suspended BOOLEAN,
  CONSTRAINT contract_pk PRIMARY KEY (contract_id),
  CONSTRAINT contract_customer_fk FOREIGN KEY (customer_id)
    REFERENCES northwind_prod.sales_gold.customer (customer_id)
);
