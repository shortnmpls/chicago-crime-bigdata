SELECT tahun, SUM(jumlah_insiden) AS insiden,
  ROUND(100 * (SUM(jumlah_insiden)
    - LAG(SUM(jumlah_insiden)) OVER (ORDER BY tahun))
    / LAG(SUM(jumlah_insiden)) OVER (ORDER BY tahun), 1) AS yoy_persen
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
GROUP BY tahun ORDER BY tahun;
