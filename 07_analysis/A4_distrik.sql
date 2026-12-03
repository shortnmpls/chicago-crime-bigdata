SELECT tahun, district, SUM(jumlah_insiden) AS insiden,
  RANK() OVER (PARTITION BY tahun
               ORDER BY SUM(jumlah_insiden) DESC) AS peringkat
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
WHERE district IS NOT NULL
GROUP BY tahun, district
QUALIFY peringkat <= 5 ORDER BY tahun, peringkat;
