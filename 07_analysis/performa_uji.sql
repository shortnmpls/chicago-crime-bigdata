-- Sebelum: tabel mentah, tanpa partisi dan cluster
SELECT district, COUNT(*) AS insiden
FROM `PROJECT_ID.chicago_crime_raw.crime_raw`
WHERE primary_type = "BATTERY" AND year = 2023 GROUP BY district;

-- Sesudah: tabel analitik, filter pada kolom partisi dan cluster
SELECT district, COUNT(*) AS insiden
FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
WHERE date >= TIMESTAMP("2023-01-01") AND date < TIMESTAMP("2024-01-01")
  AND primary_type = "BATTERY" GROUP BY district;

-- Tabel agregat
SELECT district, SUM(jumlah_insiden) AS insiden
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
WHERE tahun = 2023 AND primary_type = "BATTERY" GROUP BY district;
