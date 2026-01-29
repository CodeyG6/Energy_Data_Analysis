-- Load analytics.fact_electricity_price file
-- from the staging.eia_retail_sales_monthly

-- If need to clear table to repeat or re-pull info later:
-- TRUNCATE TABLE analytics.fact_electricity_price;

-- Note: around 11k or so of current listed prices are null, can be determined with
-- SELECT
 -- COUNT(*) AS total_rows,
 -- SUM(CASE WHEN price_cents_per_kwh IS NULL THEN 1 ELSE 0 END) AS null_price_rows,
  --SUM(CASE WHEN price_cents_per_kwh IS NOT NULL THEN 1 ELSE 0 END) AS non_null_price_rows
-- FROM staging.eia_retail_sales_monthly;
--Will give total, values with null values, then the remaining values with non-null attributes to trouibleshot

-- At the DB -> PowerBI visualization step, will drop nulls for more coherent presentation

TRUNCATE TABLE analytics.fact_electricity_price RESTART IDENTITY;

INSERT INTO analytics.fact_electricity_price (date_id, state_id, sector_id, price_cents_per_kwh)
SELECT
  d.date_id,
  s.state_id,
  sec.sector_id,
  stg.price_cents_per_kwh
FROM staging.eia_retail_sales_monthly stg
JOIN analytics.dim_state s
  ON s.state_code = stg.stateid
JOIN analytics.dim_sector sec
  ON sec.sector_code = stg.sectorid
JOIN analytics.dim_date d
  ON d.date = TO_DATE(stg.period || '-01', 'YYYY-MM-DD')
WHERE stg.price_cents_per_kwh IS NOT NULL;