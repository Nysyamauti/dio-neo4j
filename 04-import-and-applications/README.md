# 🔧 Import and Applications

## 📝 Context
This module covers the fundamentals of data ingestion in Neo4j, including techniques, functions, and library extensions such as importing `CSV` files, consuming data from external sources through `JSON` files and APIs, using APOC
for advanced ingestion tasks, and applying best practices for data transformation during import.

## 🎯 Learning Objectives
- Importing data from `CSV` files using `LOAD CSV`
- Consume `JSON` data and external APIs
- Use APOC producers for advenced ingestion
- Apply best practices for transforming data during import

## 📌 Lessons and Topics

### 1. CSV Import
Key Cypher clauses and options for importing `CSV` files:
- `LOAD CSV`: main clause for loading data from `CSV` files.
- `WITH HEADERS`: treats the first line as column names, so each row becomes a map (`row.columnName`). Without it, each row is a list (`row[0]`).
- `AS row`: variable that holds the current row during the import.
- `FIELDTERMINATOR`: defines the column delimiter (`,` by default, or `;`, `\t`, etc.).
- `FROM`: file path or URL of the source (for example, a public URL or a direct-download link).
- `CALL { ... } IN TRANSACTIONS OF X ROWS`: commits the import in batches, which is essential for large files.

### 2. APOC
APOC (Awesome Procedures On Cypher) is a library that extends Cypher with procedures and functions for specific tasks, such as consuming APIs and loading `JSON` files (for example, `CALL apoc.load.json(url)`).

### 3. Connectors
Connectors integrate Neo4j with other systems, allowing you to build graph data pipelines for migration and transformation, and to stream data from external sources into Neo4j (for example, the Kafka connector).
