SELECT primary_type, SUM(jumlah_insiden) AS insiden,
  ROUND(100 * SUM(jumlah_arrest) / SUM(jumlah_insiden), 1)
    AS arrest_rate
FROM `PROJECT_ID.chicago_crime_analytics.agg_bulanan`
GROUP BY primary_type
HAVING SUM(jumlah_insiden) >= 1000   -- ambang sampel
ORDER BY arrest_rate DESC;
