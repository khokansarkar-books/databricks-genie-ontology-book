<p align="center">
  <a href="https://www.amazon.com/dp/B0HSLNZZGW"><img src="docs/images/cover.jpg" width="240" alt="Databricks Genie & Ontology book cover"></a>
</p>

<h1 align="center">Databricks Genie & Ontology</h1>
<p align="center"><b>Specialized Semantic AI and Business Knowledge Engineering</b></p>
<p align="center">Companion code for the book by <b>Khokan Sarkar</b><br>
January 2027 edition · The Databricks Data and AI Engineering Series</p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HSLNZZGW">Kindle</a> ·
  <a href="https://www.amazon.com/dp/B0HSLHQSF3">Paperback</a>
</p>

## About the book

Genie writes SQL in seconds. Whether it writes the *right* SQL depends on the business knowledge behind it: what your company means by an active customer, contract revenue or a live contract. This book teaches **business knowledge engineering** on Databricks: capturing definitions, relationships, rules and trust signals once, governing them in Unity Catalog and Unity Ontology, and letting Genie One, Genie Agents, Genie Code, Unity Search and external AI agents use them.

One running example, **Northwind Mobility**, a vehicle-leasing company, carries you from the first domain model to production.

## What you will find here

- The competency questions and ontology YAML that model Northwind's leasing domain (Chapter 3)
- Example SQL and SQL functions that teach a Genie Agent the business (Chapter 5)
- Unity Catalog keys, comments, tags, lineage queries and a Genie-readiness audit (Chapter 7)
- Metric views with agent metadata, and the active-customer rule as governed SQL (Chapter 8)
- Document knowledge with `ai_parse_document` and `ai_extract` (Chapter 9)
- The Conversation API client, and a claims-investigation agent that calls Genie (Chapter 10)
- A claims knowledge graph on Delta, recursive path queries, Neo4j sync and GraphFrames fraud-ring detection (Chapter 11)
- Evaluation of Genie-backed agents with MLflow (Chapter 12)
- Metric view YAML and SQL templates (Appendix B)

## A look inside

<p align="center"><img src="docs/images/figure-4-1-genie-family.png" width="760" alt="Figure 4.1 The Genie family on Unity Ontology and Unity Catalog"><br>
<i>Figure 4.1 The Genie family on Unity Ontology and Unity Catalog</i></p>

<p align="center"><img src="docs/images/figure-1-2-knowledge-engineering-loop.png" width="760" alt="Figure 1.2 The business knowledge engineering loop"><br>
<i>Figure 1.2 The business knowledge engineering loop</i></p>

<p align="center"><img src="docs/images/figure-10-1-genie-one-mcp-server.png" width="760" alt="Figure 10.1 Genie and Unity Ontology tools in the Genie One MCP server"><br>
<i>Figure 10.1 Genie and Unity Ontology tools in the Genie One MCP server</i></p>

<p align="center"><b>Get the book:</b>
  <a href="https://www.amazon.com/dp/B0HSLNZZGW">Kindle</a> ·
  <a href="https://www.amazon.com/dp/B0HSLHQSF3">Paperback</a>
</p>

## What is in this repository

| Path | What it holds |
| --- | --- |
| [`chapters/`](chapters/README.md) | All 34 listings from the book, one file each, named by section number (for example `8.2-northwinds-contract-revenue-metric-view.sql`), with an index |
| [`ERRATA.md`](ERRATA.md) | Corrections to the printed listings, what is not included, and what has been tested |
| `docs/images/` | The cover and three figures from the book |

This is a light repository: the listings are building blocks you adapt to your own catalog, not a single project you deploy end to end. The book explains each one in context.

## Requirements

- A Databricks workspace with Unity Catalog enabled, and permission to create catalogs, schemas, tables and functions
- A SQL warehouse (serverless recommended) for the SQL listings; Databricks Runtime with Python for the notebooks in Chapters 10 to 12
- Genie enabled for the workspace (Chapters 5, 10 and 12)
- For Chapter 11: the GraphFrames library on your cluster, and a Neo4j database with the Neo4j Spark connector if you try the Neo4j sync

## How to use the listings

1. Clone the repository, or add it to your workspace as a Git folder.
2. Open [`chapters/README.md`](chapters/README.md) and find the section you are reading.
3. The listings use the book's catalog `northwind_prod`. Create it (or change the name to a catalog you own) before running them:

   ```sql
   CREATE CATALOG IF NOT EXISTS northwind_prod;
   CREATE SCHEMA IF NOT EXISTS northwind_prod.sales_gold;
   ```

4. Run the SQL in the SQL editor or a notebook, and the Python in a notebook. Each file's header names the section it comes from.

## Clean up

When you have finished, drop the practice catalog so it costs nothing:

```sql
DROP CATALOG IF EXISTS northwind_prod CASCADE;
```

Delete any Genie Agents you created for the exercises from the Genie page.

## Enjoying the book?

If this book or its code helped you, please consider leaving a short, honest review on Amazon. Reviews help other engineers find the book and help keep the series up to date.

**[Write a review on Amazon](https://www.amazon.com/review/create-review?asin=B0HSLNZZGW)** · ⭐ Star this repository on GitHub

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-genie-ontology/#posts): short, practical fixes for real problems

## Also in The Databricks Data and AI Engineering Series

- [Databricks for Data Engineers](https://www.amazon.com/dp/B0HRVF55LK): building, deploying and running data pipelines on the lakehouse
- [Mastering Databricks Lakeflow](https://www.amazon.com/dp/B0GZ46MK6C): ingestion, declarative pipelines and orchestration on the lakehouse
- [Mastering Databricks Unity Catalog](https://www.amazon.com/dp/B0HQQ1GY8Z): governance, security and sharing across the lakehouse
- [Mastering Databricks Lakebase](https://www.amazon.com/dp/B0HV24RDYT): operational Postgres databases alongside the lakehouse
- [The Data Architect's Guide to Databricks](https://www.amazon.com/dp/B0HCPJPNCR): designing data platforms on Databricks
- [Databricks AI/BI and Advanced Analytics](https://www.amazon.com/dp/B0HR22G39N): dashboards, Genie and advanced analytics
- [Building AI Agents on Databricks](https://www.amazon.com/dp/B0HRSRTC3T): creating AI agents on governed data
- [Building Production Agentic Solutions on Databricks](https://www.amazon.com/dp/B0HPWNDSDM): taking agentic systems to production

All of Khokan Sarkar's books are on [Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks), and their companion code is at [github.com/khokansarkar-books](https://github.com/khokansarkar-books).

## Licence and trademarks

The code in this repository is under the [MIT licence](LICENSE). The book's text, diagrams, cover and the images in `docs/images/` are © 2026, 2027 Khokan Sarkar, all rights reserved.

Databricks, Delta Lake, Unity Catalog and related names are trademarks of Databricks, Inc. Neo4j is a trademark of Neo4j, Inc. This repository and the book are independent and are not endorsed by Databricks or Neo4j. Northwind Mobility is a fictional company.
