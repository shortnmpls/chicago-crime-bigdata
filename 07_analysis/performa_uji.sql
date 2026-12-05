-- Sebelum: tabel mentah, tanpa cluster
SELECT district, COUNT(*) AS insiden
FROM `PROJECT_ID.chicago_crime_raw.crime_raw`
WHERE primary_type = "BATTERY" AND year = 2023 GROUP BY district;

-- Sesudah: tabel analitik (cluster pada primary_type dan district)
SELECT district, COUNT(*) AS insiden
FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
WHERE primary_type = "BATTERY" AND year = 2023 GROUP BY district;

-- Tabel agregat
SELECT district, SUM(jumlah_insiden) AS insiden
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
WHERE tahun = 2023 AND primary_type = "BATTERY" GROUP BY district;
