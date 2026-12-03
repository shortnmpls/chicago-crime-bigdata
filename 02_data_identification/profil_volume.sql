-- Bukti Volume untuk tabel 5V (Bab 2.2)
SELECT COUNT(*) AS jumlah_baris,
       MIN(date) AS tanggal_awal,
       MAX(date) AS tanggal_akhir
FROM `bigquery-public-data.chicago_crime.crime`;
