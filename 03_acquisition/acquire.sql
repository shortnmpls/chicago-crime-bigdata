-- 1. Dataset penyimpanan (lokasi harus sama dengan tabel publik: US)
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.chicago_crime_raw`
  OPTIONS (location = 'US');
CREATE SCHEMA IF NOT EXISTS `PROJECT_ID.chicago_crime_stg`
  OPTIONS (location = 'US');

-- 2. Pemeriksaan sumber
SELECT COUNT(*) AS jumlah_baris,
       MIN(date) AS tanggal_awal,
       MAX(date) AS tanggal_akhir
FROM `bigquery-public-data.chicago_crime.crime`;

-- 3. Salinan utuh tanpa perubahan
CREATE TABLE `PROJECT_ID.chicago_crime_raw.crime_raw` AS
SELECT * FROM `bigquery-public-data.chicago_crime.crime`;

-- 4. Verifikasi jumlah baris
SELECT
  (SELECT COUNT(*) FROM
     `bigquery-public-data.chicago_crime.crime`) AS baris_sumber,
  (SELECT COUNT(*) FROM
     `PROJECT_ID.chicago_crime_raw.crime_raw`)   AS baris_salinan;
