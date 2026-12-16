"""Load the 9 Olist CSVs from data/raw/ into the `raw` schema.

Run from the repo root (after `pip install -e .`):  python -m warehouse.load_raw

Safe to run again: it empties the raw tables first, then reloads everything.
"""
from pathlib import Path

import pandas as pd
from sqlalchemy import text

from warehouse.db import get_engine

RAW_DIR = Path(__file__).resolve().parents[2] / "data" / "raw"

# Order matters: parents before children, or foreign keys will reject rows.
TABLES = [
    ("olist_customers_dataset.csv", "customers"),
    ("olist_sellers_dataset.csv", "sellers"),
    ("product_category_name_translation.csv", "product_category_name_translation"),
    ("olist_products_dataset.csv", "products"),
    ("olist_orders_dataset.csv", "orders"),
    ("olist_order_items_dataset.csv", "order_items"),
    ("olist_order_payments_dataset.csv", "order_payments"),
    ("olist_order_reviews_dataset.csv", "order_reviews"),
    ("olist_geolocation_dataset.csv", "geolocation"),
]

# Column-name endings that mark a date, so it is converted before loading.
DATE_MARKERS = ("_date", "_timestamp", "_approved_at")


def read_csv(csv_name: str) -> pd.DataFrame:
    """Read one CSV with the right types for PostgreSQL."""
    path = RAW_DIR / csv_name
    # Zip codes must stay text: as numbers, "01310" would become 1310.
    header = pd.read_csv(path, nrows=0).columns
    zip_cols = {c: str for c in header if "zip_code_prefix" in c}
    df = pd.read_csv(path, dtype=zip_cols)

    for col in df.columns:
        if col.endswith(DATE_MARKERS):
            df[col] = pd.to_datetime(df[col])
    return df


def empty_raw_tables(engine) -> None:
    """Delete all rows so the script can be run again without duplicate-key errors."""
    names = ", ".join(f"raw.{table}" for _, table in TABLES)
    with engine.begin() as conn:
        conn.execute(text(f"TRUNCATE {names}"))


def load_table(csv_name: str, table: str, engine) -> int:
    """Load one CSV into raw.<table> and return the number of rows loaded."""
    df = read_csv(csv_name)
    # "append" keeps the keys and types from 01_raw_schema.sql ("replace" would drop them).
    # chunksize + method="multi" sends 5,000 rows per INSERT instead of one at a time.
    df.to_sql(
        table,
        engine,
        schema="raw",
        if_exists="append",
        index=False,
        chunksize=5000,
        method="multi",
    )
    return len(df)


def main() -> None:
    engine = get_engine()
    empty_raw_tables(engine)
    for csv_name, table in TABLES:
        n = load_table(csv_name, table, engine)
        print(f"raw.{table:<35} {n:>9,} rows")
    print("Done.")


if __name__ == "__main__":
    main()