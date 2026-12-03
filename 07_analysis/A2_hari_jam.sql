SELECT hari_ke, nama_hari, jam, SUM(jumlah_insiden) AS insiden
FROM `PROJECT_ID.chicago_crime_analytics.agg_hari_jam`
GROUP BY hari_ke, nama_hari, jam ORDER BY hari_ke, jam;
