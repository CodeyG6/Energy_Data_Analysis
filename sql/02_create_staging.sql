CREATE TABLE IF NOT EXISTS staging.eia_retail_sales_monthly (
  period TEXT NOT NULL,          -- e.g., '2024-11'
  stateid TEXT NOT NULL,         -- e.g., 'SC'
  sectorid TEXT NOT NULL,        -- e.g., 'RES'
  price_cents_per_kwh NUMERIC(10,4),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (period, stateid, sectorid)
);