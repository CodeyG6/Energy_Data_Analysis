
-- load sectors
INSERT INTO analytics.dim_sector (sector_code, sector_name)
VALUES
  ('RES', 'Residential'),
  ('COM', 'Commercial'),
  ('IND', 'Industrial'),
  ('ALL', 'All Sectors')
ON CONFLICT (sector_code) DO NOTHING;

-- load states + DC
INSERT INTO analytics.dim_state (state_code, state_name, region)
VALUES
('AL','Alabama','South'),('AK','Alaska','West'),('AZ','Arizona','West'),('AR','Arkansas','South'),
('CA','California','West'),('CO','Colorado','West'),('CT','Connecticut','Northeast'),('DE','Delaware','South'),
('DC','District of Columbia','South'),('FL','Florida','South'),('GA','Georgia','South'),('HI','Hawaii','West'),
('ID','Idaho','West'),('IL','Illinois','Midwest'),('IN','Indiana','Midwest'),('IA','Iowa','Midwest'),
('KS','Kansas','Midwest'),('KY','Kentucky','South'),('LA','Louisiana','South'),('ME','Maine','Northeast'),
('MD','Maryland','South'),('MA','Massachusetts','Northeast'),('MI','Michigan','Midwest'),('MN','Minnesota','Midwest'),
('MS','Mississippi','South'),('MO','Missouri','Midwest'),('MT','Montana','West'),('NE','Nebraska','Midwest'),
('NV','Nevada','West'),('NH','New Hampshire','Northeast'),('NJ','New Jersey','Northeast'),('NM','New Mexico','West'),
('NY','New York','Northeast'),('NC','North Carolina','South'),('ND','North Dakota','Midwest'),('OH','Ohio','Midwest'),
('OK','Oklahoma','South'),('OR','Oregon','West'),('PA','Pennsylvania','Northeast'),('RI','Rhode Island','Northeast'),
('SC','South Carolina','South'),('SD','South Dakota','Midwest'),('TN','Tennessee','South'),('TX','Texas','South'),
('UT','Utah','West'),('VT','Vermont','Northeast'),('VA','Virginia','South'),('WA','Washington','West'),
('WV','West Virginia','South'),('WI','Wisconsin','Midwest'),('WY','Wyoming','West')
ON CONFLICT (state_code) DO NOTHING;


-- convert dates

INSERT INTO analytics.dim_date (date, year, month, month_name, quarter)
SELECT
  d::date AS date,
  EXTRACT(YEAR FROM d)::int AS year,
  EXTRACT(MONTH FROM d)::int AS month,
  TO_CHAR(d, 'Mon') AS month_name,
  EXTRACT(QUARTER FROM d)::int AS quarter
FROM generate_series('2010-01-01'::date, date_trunc('month', CURRENT_DATE)::date, interval '1 month') AS d
ON CONFLICT (date) DO NOTHING;


-- aggregate relevant metrics

SELECT 'dim_state' AS table, COUNT(*) FROM analytics.dim_state
UNION ALL
SELECT 'dim_sector', COUNT(*) FROM analytics.dim_sector
UNION ALL
SELECT 'dim_date', COUNT(*) FROM analytics.dim_date;