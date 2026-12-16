-- Raw layer: one table per Olist CSV, columns exactly as in the files.
-- YOU WRITE THIS FILE (Task 3). One example is given so you see the style.
--
-- Rules:
--   * Every table gets a PRIMARY KEY (or a comment explaining why it can't).
--   * Add FOREIGN KEYs for the links you found in docs/data_notes.md.
--   * Pick types on purpose: TIMESTAMP for dates, NUMERIC(10,2) for money.

CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE raw.customers (
    customer_id              TEXT PRIMARY KEY,
    customer_unique_id       TEXT NOT NULL,
    customer_zip_code_prefix TEXT,   -- TEXT, not INT: leading zeros matter
    customer_city            TEXT,
    customer_state           CHAR(2)
);

-- TODO: raw.sellers
-- TODO: raw.products
-- TODO: raw.product_category_name_translation
-- TODO: raw.orders            (FK to raw.customers)
-- TODO: raw.order_items       (composite PK? FKs to orders, products, sellers)
-- TODO: raw.order_payments
-- TODO: raw.order_reviews     (review_id is NOT unique: what will you do?)
-- TODO: raw.geolocation       (no natural key: what will you do?)
