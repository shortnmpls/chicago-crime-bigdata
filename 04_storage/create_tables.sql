-- 04_storage/create_tables.sql
-- Hanya membuat dataset. Project berada pada mode sandbox (tanpa DML),
-- sehingga tabel bersih dibuat dengan CTAS pada 05_cleaning/clean.sql.
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.chicago_crime_clean`
  OPTIONS (location = 'US');
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.chicago_crime_analytics`
  OPTIONS (location = 'US');
