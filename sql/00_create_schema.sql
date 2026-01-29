-- schema setup

CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS analytics;

-- dimension table set up

CREATE TABLE IF NOT EXISTS analytics.dim_state (
    state_id SERIAL PRIMARY KEY,
    state_code CHAR(2) UNIQUE NOT NULL,
    state_name TEXT NOT NULL,
    region TEXT
);

CREATE TABLE IF NOT EXISTS analytics.dim_sector (
    sector_id SERIAL PRIMARY KEY,
    sector_code TEXT UNIQUE NOT NULL,
    sector_name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS analytics.dim_date (
    date_id SERIAL PRIMARY KEY,
    date DATE UNIQUE NOT NULL,
    year INT NOT NULL,
    month INT NOT NULL,
    month_name TEXT NOT NULL,
    quarter INT NOT NULL
);

-- fact table

CREATE TABLE IF NOT EXISTS analytics.fact_electricity_price (
    fact_id SERIAL PRIMARY KEY,
    date_id INT REFERENCES analytics.dim_date(date_id),
    state_id INT REFERENCES analytics.dim_state(state_id),
    sector_id INT REFERENCES analytics.dim_sector(sector_id),
    price_cents_per_kwh NUMERIC(8,4)
);