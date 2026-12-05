-- Kelengkapan data per tahun
SELECT year, COUNT(*) AS jumlah_baris, MAX(date) AS tanggal_terakhir
FROM `PROJECT_ID.chicago_crime_raw.crime_raw`
GROUP BY year
ORDER BY year;

-- Tabel tersaring: hanya membatasi cakupan, tidak mengubah nilai
CREATE OR REPLACE TABLE `PROJECT_ID.chicago_crime_stg.crime_filtered` AS
SELECT * EXCEPT (updated_on, location)
FROM `PROJECT_ID.chicago_crime_raw.crime_raw`
WHERE year BETWEEN 2015 AND 2025;  -- sesuaikan dengan hasil pemeriksaan

-- Bukti sebelum dan sesudah
SELECT
  (SELECT COUNT(*) FROM
     `PROJECT_ID.chicago_crime_raw.crime_raw`)        AS baris_sebelum,
  (SELECT COUNT(*) FROM
     `PROJECT_ID.chicago_crime_stg.crime_filtered`)   AS baris_sesudah;
