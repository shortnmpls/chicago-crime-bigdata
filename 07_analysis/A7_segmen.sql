WITH t AS (SELECT * FROM
  `PROJECT_ID.chicago_crime_analytics.crime_analytics`)
SELECT "waktu_hari" AS dimensi, waktu_hari AS nilai,
  COUNT(*) AS insiden, ROUND(100 * AVG(arrest_flag), 1) AS arrest_rate
FROM t GROUP BY nilai
UNION ALL
SELECT "domestic", CAST(domestic AS STRING), COUNT(*),
  ROUND(100 * AVG(arrest_flag), 1) FROM t GROUP BY 2
UNION ALL
SELECT "lokasi", location_description, COUNT(*),
  ROUND(100 * AVG(arrest_flag), 1)
FROM t GROUP BY 2 HAVING COUNT(*) >= 20000;   -- ambang sampel
