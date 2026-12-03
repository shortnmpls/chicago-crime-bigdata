-- 04_storage/create_tables.sql
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.chicago_crime_clean`
  OPTIONS (location = 'US');
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.chicago_crime_analytics`
  OPTIONS (location = 'US');

CREATE TABLE `PROJECT_ID.chicago_crime_clean.crime_clean` (
  unique_key INT64 NOT NULL,
  case_number STRING,
  date TIMESTAMP NOT NULL,
  block STRING,
  iucr STRING,
  primary_type STRING,
  description STRING,
  location_description STRING,
  arrest BOOL,
  domestic BOOL,
  beat INT64,
  district INT64,
  ward INT64,
  community_area INT64,
  fbi_code STRING,
  x_coordinate FLOAT64,
  y_coordinate FLOAT64,
  year INT64,
  latitude FLOAT64,
  longitude FLOAT64
)
PARTITION BY TIMESTAMP_TRUNC(date, MONTH)
CLUSTER BY primary_type, district
OPTIONS (description = 'Data kejahatan Chicago setelah validasi');
