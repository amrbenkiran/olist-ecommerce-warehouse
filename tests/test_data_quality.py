"""Data-quality tests. Run from the repo root with: pytest
They need the database running and loaded (Tasks 1 to 4).
"""
import pytest
from sqlalchemy import text

from warehouse.db import get_engine


@pytest.fixture(scope="module")
def conn():
    with get_engine().connect() as c:
        yield c


def scalar(conn, sql: str):
    return conn.execute(text(sql)).scalar()


def test_orders_loaded(conn):
    # Matches the row count in docs/data_notes.md
    assert scalar(conn, "SELECT COUNT(*) FROM raw.orders") == 99_441


def test_every_order_has_a_customer(conn):
    orphans = scalar(conn, """
        SELECT COUNT(*) FROM raw.orders o
        LEFT JOIN raw.customers c USING (customer_id)
        WHERE c.customer_id IS NULL
    """)
    assert orphans == 0


def test_no_negative_prices(conn):
    negatives = scalar(conn, "SELECT COUNT(*) FROM raw.order_items WHERE price < 0 OR freight_value < 0")
    assert negatives == 0


def test_review_scores_between_1_and_5(conn):
    bad = scalar(conn, "SELECT COUNT(*) FROM raw.order_reviews WHERE review_score NOT BETWEEN 1 AND 5")
    assert bad == 0