-- =====================================================================
-- Project 4 - Sales Data Warehouse : STAR SCHEMA DDL (SQLite)
-- Grain of the fact table: ONE ROW PER SALE LINE (one sale_id in project4_sales.csv)
-- =====================================================================
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_date;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_branch;
DROP TABLE IF EXISTS etl_rejected_sales;

-- ---------- Date dimension (one row per calendar day in the sales period) ----------
CREATE TABLE dim_date (
    date_key      INTEGER PRIMARY KEY,      -- surrogate key in YYYYMMDD form, e.g. 20260131
    full_date     TEXT    NOT NULL UNIQUE,  -- ISO date 'YYYY-MM-DD'
    day_of_month  INTEGER NOT NULL,
    month_num     INTEGER NOT NULL,
    month_name    TEXT    NOT NULL,
    year_month    TEXT    NOT NULL,         -- 'YYYY-MM' used for monthly reporting
    quarter       INTEGER NOT NULL,
    year          INTEGER NOT NULL,
    weekday_name  TEXT    NOT NULL,
    is_weekend    INTEGER NOT NULL          -- 1 = Saturday/Sunday
);

-- ---------- Product dimension ----------
CREATE TABLE dim_product (
    product_key           INTEGER PRIMARY KEY AUTOINCREMENT,  -- surrogate key
    product_id            TEXT NOT NULL UNIQUE,               -- natural/business key from source
    product_name          TEXT NOT NULL,
    category              TEXT NOT NULL,
    reference_price_ugx   INTEGER NOT NULL                    -- CURRENT list price (NOT used for revenue)
);

-- ---------- Branch dimension ----------
CREATE TABLE dim_branch (
    branch_key   INTEGER PRIMARY KEY AUTOINCREMENT,  -- surrogate key
    branch_id    TEXT NOT NULL UNIQUE,               -- natural/business key from source
    branch_name  TEXT NOT NULL,
    region       TEXT NOT NULL
);

-- ---------- Fact table : one row per sale line ----------
CREATE TABLE fact_sales (
    sale_id         TEXT    PRIMARY KEY,                 -- degenerate dimension (source sale line id)
    date_key        INTEGER NOT NULL REFERENCES dim_date(date_key),
    product_key     INTEGER NOT NULL REFERENCES dim_product(product_key),
    branch_key      INTEGER NOT NULL REFERENCES dim_branch(branch_key),
    quantity        INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_ugx  INTEGER NOT NULL CHECK (unit_price_ugx > 0),  -- HISTORICAL transaction price
    revenue_ugx     INTEGER NOT NULL                     -- quantity * historical unit_price_ugx
);

CREATE INDEX ix_fact_date    ON fact_sales(date_key);
CREATE INDEX ix_fact_product ON fact_sales(product_key);
CREATE INDEX ix_fact_branch  ON fact_sales(branch_key);

-- ---------- Audit table: rows rejected by ETL validation, with the reason ----------
CREATE TABLE etl_rejected_sales (
    sale_id         TEXT,
    sale_date       TEXT,
    branch_id       TEXT,
    product_id      TEXT,
    quantity        TEXT,
    unit_price_ugx  TEXT,
    reject_reason   TEXT NOT NULL
);
