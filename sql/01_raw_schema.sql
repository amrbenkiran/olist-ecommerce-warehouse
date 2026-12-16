-- Raw layer: one table per Olist CSV, columns exactly as in the files.
-- Order matters: parent tables come before the tables that link to them.

CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE raw.customers (
    customer_id              TEXT PRIMARY KEY,
    customer_unique_id       TEXT NOT NULL,   -- the real person; one per buyer
    customer_zip_code_prefix TEXT,            -- TEXT, not INT: leading zeros matter
    customer_city            TEXT,
    customer_state           CHAR(2)
);

CREATE TABLE raw.sellers (
    seller_id              TEXT PRIMARY KEY,
    seller_zip_code_prefix TEXT,
    seller_city            TEXT,
    seller_state           CHAR(2)
);

CREATE TABLE raw.product_category_name_translation (
    product_category_name         TEXT PRIMARY KEY,
    product_category_name_english TEXT
);

CREATE TABLE raw.products (
    product_id                 TEXT PRIMARY KEY,
    product_category_name      TEXT,     -- no foreign key: 13 categories have no translation
    product_name_lenght        INTEGER,  -- Olist's typo, kept as in the CSV
    product_description_lenght INTEGER,
    product_photos_qty         INTEGER,
    product_weight_g           INTEGER,
    product_length_cm          INTEGER,
    product_height_cm          INTEGER,
    product_width_cm           INTEGER
);

CREATE TABLE raw.orders (
    order_id                      TEXT PRIMARY KEY,
    customer_id                   TEXT NOT NULL REFERENCES raw.customers(customer_id),
    order_status                  TEXT,
    order_purchase_timestamp      TIMESTAMP,
    order_approved_at             TIMESTAMP,
    order_delivered_carrier_date  TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

CREATE TABLE raw.order_items (
    order_id            TEXT REFERENCES raw.orders(order_id),
    order_item_id       INTEGER,
    product_id          TEXT REFERENCES raw.products(product_id),
    seller_id           TEXT REFERENCES raw.sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price               NUMERIC(10,2),
    freight_value       NUMERIC(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE raw.order_payments (
    order_id             TEXT REFERENCES raw.orders(order_id),
    payment_sequential   INTEGER,
    payment_type         TEXT,
    payment_installments INTEGER,
    payment_value        NUMERIC(10,2),
    PRIMARY KEY (order_id, payment_sequential)
);

-- review_id alone repeats 814 times (one review linked to several orders),
-- but (review_id, order_id) is always unique.
CREATE TABLE raw.order_reviews (
    review_id               TEXT,
    order_id                TEXT REFERENCES raw.orders(order_id),
    review_score            INTEGER,
    review_comment_title    TEXT,
    review_comment_message  TEXT,
    review_creation_date    TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    PRIMARY KEY (review_id, order_id)
);

-- No primary key: about 1 million rows, 261,831 exact duplicates, no unique column.
-- Kept as a raw copy; cleaned in the next layer.
CREATE TABLE raw.geolocation (
    geolocation_zip_code_prefix TEXT,
    geolocation_lat             DOUBLE PRECISION,
    geolocation_lng             DOUBLE PRECISION,
    geolocation_city            TEXT,
    geolocation_state           CHAR(2)
);