"""Load the 9 Olist CSVs from data/raw/ into the `raw` schema.

Run from the repo root (after `pip install -e .`):  python -m warehouse.load_raw
YOU WRITE THE TODOs (Task 4).
"""
from pathlib import Path

import pandas as pd

from warehouse.db import get_engine

RAW_DIR = Path(__file__).resolve().parents[2] / "data" / "raw"

# Order matters: parents before children, or foreign keys will reject rows.
# TODO: put all 9 (csv file name, table name) pairs here, in a safe order.
TABLES = [
    ("olist_customers_dataset.csv", "customers"),
    # ...
]


def load_table(csv_name: str, table: str, engine) -> int:
    """Load one CSV into raw.<table> and return the number of rows loaded."""
    df = pd.read_csv(RAW_DIR / csv_name)
    # TODO: convert date columns to datetimes (hint: pd.to_datetime)
    # TODO: handle the duplicates you found in Tasks 2 and 3
    # TODO: write with df.to_sql(table, engine, schema="raw", if_exists="append", index=False)
    #       "append" (not "replace") keeps the keys and types from 01_raw_schema.sql
    # TODO: return the number of rows
    raise NotImplementedError


def main() -> None:
    engine = get_engine()
    for csv_name, table in TABLES:
        n = load_table(csv_name, table, engine)
        print(f"raw.{table:<35} {n:>8} rows")


if __name__ == "__main__":
    main()
