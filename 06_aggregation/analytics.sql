-- 06_aggregation/analytics.sql
CREATE OR REPLACE TABLE `PROJECT_ID.chicago_crime_analytics.crime_analytics`
CLUSTER BY primary_type, district AS
SELECT
  c.*,
  EXTRACT(MONTH FROM c.date) AS bulan,
  EXTRACT(HOUR FROM c.date)  AS jam,
  k.hari_ke, k.nama_hari, k.is_weekend,
  CASE WHEN EXTRACT(HOUR FROM c.date) BETWEEN 5 AND 11 THEN "PAGI"
       WHEN EXTRACT(HOUR FROM c.date) BETWEEN 12 AND 16 THEN "SIANG"
       WHEN EXTRACT(HOUR FROM c.date) BETWEEN 17 AND 20 THEN "SORE"
       ELSE "MALAM" END AS waktu_hari,
  CAST(c.arrest AS INT64)   AS arrest_flag,
  CAST(c.domestic AS INT64) AS domestic_flag,
  COALESCE(j.kelompok, "LAINNYA") AS kelompok_kejahatan,
  c.latitude IS NOT NULL AS ada_koordinat,
  CASE WHEN c.year < 2020 THEN "PRA-2020"
       WHEN c.year <= 2021 THEN "2020-2021"
       ELSE "PASCA-2021" END AS periode
FROM `PROJECT_ID.chicago_crime_clean.crime_clean` AS c
LEFT JOIN `PROJECT_ID.chicago_crime_analytics.dim_kalender` AS k
  ON DATE(c.date) = k.tanggal
LEFT JOIN `PROJECT_ID.chicago_crime_analytics.dim_jenis_kejahatan` AS j
  ON c.primary_type = j.primary_type;

CREATE OR REPLACE TABLE `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
CLUSTER BY district, primary_type AS
SELECT year AS tahun, bulan, DATE(year, bulan, 1) AS bulan_tanggal,
       district, primary_type, kelompok_kejahatan,
       COUNT(*) AS jumlah_insiden,
       SUM(arrest_flag)   AS jumlah_arrest,
       SUM(domestic_flag) AS jumlah_domestic
FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
GROUP BY year, bulan, district, primary_type, kelompok_kejahatan;

CREATE OR REPLACE TABLE `PROJECT_ID.chicago_crime_analytics.agg_hari_jam` AS
SELECT year AS tahun, hari_ke, nama_hari, jam, kelompok_kejahatan,
       COUNT(*) AS jumlah_insiden,
       SUM(arrest_flag) AS jumlah_arrest
FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
GROUP BY tahun, hari_ke, nama_hari, jam, kelompok_kejahatan;
