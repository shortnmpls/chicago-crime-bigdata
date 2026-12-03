SELECT primary_type, SUM(jumlah_insiden) AS insiden,
  ROUND(100 * SUM(SUM(jumlah_insiden))
    OVER (ORDER BY SUM(jumlah_insiden) DESC)
    / SUM(SUM(jumlah_insiden)) OVER (), 1) AS persen_kumulatif
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
GROUP BY primary_type ORDER BY insiden DESC;
