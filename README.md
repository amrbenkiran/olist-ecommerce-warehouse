# Olist E-commerce Data Warehouse

> One sentence: what this is and who it's for. (Write this last.)

<!-- Badges go here later: CI status, Python version, licence -->

## Key findings
<!-- Your 3 best findings, each with a number. Copy from docs/findings.md -->
1. TODO
2. TODO
3. TODO

## Business questions answered
<!-- Table: question | file | one-line answer -->

## Schema
<!-- Replace with your own diagram (dbdiagram.io image, or finish the Mermaid below) -->
```mermaid
erDiagram
    dim_customer ||--o{ fact_order_items : places
```

## Performance: index experiment
<!-- The query, time before, index added, time after, EXPLAIN ANALYZE output -->

## Dashboard
<!-- Screenshot or GIF, added in March -->

## How to run
Needs Docker Desktop and Python 3.10+. Commands below are for PowerShell on Windows.
```powershell
copy .env.example .env             # then open .env and set a password
docker compose up -d               # starts Postgres and creates the raw schema
# download the 9 CSVs from Kaggle into data\raw\ (link below)
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
pip install -e .
python -m warehouse.load_raw
pytest
```

## Data
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce),
licensed CC BY-NC-SA 4.0. Not included in this repo.

## Limits
<!-- What the data can't tell you: Brazil only, 2016 to 2018, anonymised, ... -->

## Licence
Code: MIT. Data: see above.
