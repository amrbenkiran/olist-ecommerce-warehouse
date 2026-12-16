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
    # TODO: make this exact: compare with the row count in docs/data_notes.md
    assert scalar(conn, "SELECT COUNT(*) FROM raw.orders") > 0


def test_every_order_has_a_customer(conn):
    orphans = scalar(conn, """
        SELECT COUNT(*) FROM raw.orders o
        LEFT JOIN raw.customers c USING (customer_id)
        WHERE c.customer_id IS NULL
    """)
    assert orphans == 0


# TODO (Task 5): add one test of your own, e.g. no negative prices,
# or every delivered order has a delivery date.
