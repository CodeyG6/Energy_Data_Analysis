-- Add EIA regions/state codes which turns out to iunclude census divisions and a US total
-- IF they exist updated as placeholders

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