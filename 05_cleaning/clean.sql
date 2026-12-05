-- 05_cleaning/clean.sql
CREATE OR REPLACE TABLE `PROJECT_ID.chicago_crime_clean.crime_clean`
PARTITION BY TIMESTAMP_TRUNC(date, MONTH)
CLUSTER BY primary_type, district AS
SELECT
  unique_key, case_number, date, block, iucr, primary_type,
  description, location_description, arrest, domestic, beat,
  COALESCE(district, DIV(beat, 100)) AS district,   -- aturan 7
  ward, community_area, fbi_code,
  x_coordinate, y_coordinate, year, latitude, longitude
FROM (
  SELECT
    unique_key,
    case_number,
    date,
    UPPER(TRIM(block)) AS block,
    UPPER(TRIM(iucr)) AS iucr,
    CASE UPPER(TRIM(REGEXP_REPLACE(primary_type, r'\s+', ' ')))
      WHEN 'NON - CRIMINAL' THEN 'NON-CRIMINAL'          -- aturan 8
      WHEN 'CRIM SEXUAL ASSAULT' THEN 'CRIMINAL SEXUAL ASSAULT'
      ELSE UPPER(TRIM(REGEXP_REPLACE(primary_type, r'\s+', ' ')))
    END AS primary_type,
    UPPER(TRIM(description)) AS description,
    COALESCE(NULLIF(UPPER(TRIM(location_description)), ''),
             'UNKNOWN') AS location_description,  -- aturan 9
    arrest, domestic, beat, district,
    IF(ward BETWEEN 1 AND 50, ward, NULL) AS ward,   -- aturan 6
    IF(community_area BETWEEN 1 AND 77, community_area, NULL)
       AS community_area,
    UPPER(TRIM(fbi_code)) AS fbi_code,
    IF(latitude BETWEEN 41.6 AND 42.1
       AND longitude BETWEEN -88.0 AND -87.5,        -- aturan 5
       x_coordinate, NULL) AS x_coordinate,
    IF(latitude BETWEEN 41.6 AND 42.1
       AND longitude BETWEEN -88.0 AND -87.5,
       y_coordinate, NULL) AS y_coordinate,
    EXTRACT(YEAR FROM date) AS year,                 -- aturan 4
    IF(latitude BETWEEN 41.6 AND 42.1
       AND longitude BETWEEN -88.0 AND -87.5,
       latitude, NULL) AS latitude,
    IF(latitude BETWEEN 41.6 AND 42.1
       AND longitude BETWEEN -88.0 AND -87.5,
       longitude, NULL) AS longitude
  FROM `PROJECT_ID.chicago_crime_stg.crime_filtered`
  WHERE unique_key IS NOT NULL                       -- aturan 1
    AND date IS NOT NULL
    AND primary_type IS NOT NULL
    AND date <= CURRENT_TIMESTAMP()                  -- aturan 3
)
WHERE TRUE
QUALIFY ROW_NUMBER() OVER (PARTITION BY unique_key
                           ORDER BY date) = 1;       -- aturan 2
