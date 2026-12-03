-- 06_aggregation/dim_tables.sql
CREATE TABLE `PROJECT_ID.chicago_crime_analytics.dim_kalender` AS
SELECT
  tanggal,
  EXTRACT(DAYOFWEEK FROM tanggal) AS hari_ke,
  ["Minggu","Senin","Selasa","Rabu","Kamis","Jumat","Sabtu"]
    [OFFSET(EXTRACT(DAYOFWEEK FROM tanggal) - 1)] AS nama_hari,
  EXTRACT(DAYOFWEEK FROM tanggal) IN (1, 7) AS is_weekend
FROM UNNEST(GENERATE_DATE_ARRAY("2015-01-01", "2025-12-31")) AS tanggal;
-- sesuaikan rentang dengan periode pada Tahap 3

CREATE TABLE `PROJECT_ID.chicago_crime_analytics.dim_jenis_kejahatan` AS
SELECT * FROM UNNEST([
  STRUCT("HOMICIDE" AS primary_type, "KEKERASAN" AS kelompok),
  ("ASSAULT", "KEKERASAN"), ("BATTERY", "KEKERASAN"),
  ("ROBBERY", "KEKERASAN"), ("CRIMINAL SEXUAL ASSAULT", "KEKERASAN"),
  ("THEFT", "PROPERTI"), ("BURGLARY", "PROPERTI"),
  ("MOTOR VEHICLE THEFT", "PROPERTI"), ("CRIMINAL DAMAGE", "PROPERTI"),
  ("NARCOTICS", "NARKOTIKA"), ("OTHER NARCOTIC VIOLATION", "NARKOTIKA")
  -- lengkapi dengan hasil SELECT DISTINCT primary_type
]);
