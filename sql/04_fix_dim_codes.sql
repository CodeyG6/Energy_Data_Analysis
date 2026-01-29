-- Allow non-2-letter region codes
ALTER TABLE analytics.dim_state
ALTER COLUMN state_code TYPE TEXT;

-- EIA region/stateid codes
INSERT INTO analytics.dim_state (state_code, state_name, region)
VALUES
  ('US',  'United States',           'National'),
  ('NEW', 'New England',             'Census Division'),
  ('MAT', 'Middle Atlantic',         'Census Division'),
  ('ENC', 'East North Central',      'Census Division'),
  ('WNC', 'West North Central',      'Census Division'),
  ('SAT', 'South Atlantic',          'Census Division'),
  ('ESC', 'East South Central',      'Census Division'),
  ('WSC', 'West South Central',      'Census Division'),
  ('MTN', 'Mountain',                'Census Division'),
  ('PACC','Pacific Contiguous',      'Census Division'),
  ('PACN','Pacific Noncontiguous',   'Census Division')
ON CONFLICT (state_code) DO UPDATE
SET state_name = EXCLUDED.state_name,
    region     = EXCLUDED.region;

-- Extra sectors seen in staging
INSERT INTO analytics.dim_sector (sector_code, sector_name)
VALUES
  ('OTH', 'Other'),
  ('TRA', 'Transportation')
ON CONFLICT (sector_code) DO UPDATE
SET sector_name = EXCLUDED.sector_name;