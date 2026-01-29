-- add two additional codes from staging

INSERT INTO analytics.dim_sector (sector_code, sector_name)
VALUES
  ('OTH', 'Other'),
  ('TRA', 'Transportation')
ON CONFLICT (sector_code) DO UPDATE
SET sector_name = EXCLUDED.sector_name;