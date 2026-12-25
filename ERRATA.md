# Errata and notes

For *Databricks Genie & Ontology*, January 2027 edition. If you find a problem in a listing, open an issue with the section number and the error message.

## Corrections to printed listings

None so far.

## What is not included

- **Sample data.** The book shows Northwind Mobility's tables and results to explain the ideas; it does not ship a dataset. Create the tables in Chapter 7 (7.2 and 7.6) and load a few rows of your own to try the queries.
- **`northwind_prod.sales_gold.calendar`** (used in 8.8) is a plain date table with one row per day in a `snapshot_date` column. Any calendar table you already have will do.
- **Section 2.5 (Turtle).** The four RDF fragments illustrate the notation and leave out their `@prefix` lines, so they will not load into a triple store as they are. Add prefixes for `nw:`, `rdfs:`, `sh:` and `skos:` if you want to try them.
- **Section 10.2.** `client` stands for a thin wrapper over the Genie Conversation REST API, as the book explains; use the Databricks SDK or your own HTTP client.
- **Section 10.6, part 2** is the agent's instruction text, not code.
- **Section 12.1.** `eval_set`, `investigate` and `TEST_USER_TOKEN` come from the agent you built in Chapter 10.
- **Section 11.3** reads Neo4j credentials from a secret scope named `neo4j`; create it first.
- **Appendix B** listings are templates: replace every `<placeholder>` before running them.

## What has been tested

- Every Python file compiles, and every YAML listing (including the YAML inside the metric views) parses.
- The SQL listings without template placeholders parse with a Databricks SQL parser.
- The listings have **not** yet been run end to end in a Databricks workspace. Genie, Unity Ontology and the Genie One MCP server change often; check the product status notes in the book for any feature you rely on.
