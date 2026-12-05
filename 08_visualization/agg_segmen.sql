-- 08_visualization/agg_segmen.sql
CREATE OR REPLACE TABLE `PROJECT_ID.chicago_crime_analytics.agg_segmen`
CLUSTER BY location_description AS
SELECT year AS tahun, waktu_hari, domestic_flag,
       location_description, kelompok_kejahatan,
       COUNT(*) AS jumlah_insiden, SUM(arrest_flag) AS jumlah_arrest
FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
GROUP BY tahun, waktu_hari, domestic_flag,
         location_description, kelompok_kejahatan;
