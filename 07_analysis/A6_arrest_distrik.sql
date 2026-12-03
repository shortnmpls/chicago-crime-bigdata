SELECT tahun, district, SUM(jumlah_insiden) AS insiden,
  ROUND(100 * SUM(jumlah_arrest) / SUM(jumlah_insiden), 1)
    AS arrest_rate
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
WHERE district IS NOT NULL
GROUP BY tahun, district ORDER BY district, tahun;
