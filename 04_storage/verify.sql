-- Jumlah baris dan ukuran tabel pada lapisan mentah dan staging
SELECT table_id, row_count, size_bytes / POW(1024, 3) AS ukuran_gib
FROM `PROJECT_ID.chicago_crime_raw.__TABLES__`;

SELECT table_id, row_count, size_bytes / POW(1024, 3) AS ukuran_gib
FROM `PROJECT_ID.chicago_crime_stg.__TABLES__`;

-- Skema tabel mentah
SELECT column_name, data_type, is_nullable
FROM `PROJECT_ID.chicago_crime_raw`.INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'crime_raw'
ORDER BY ordinal_position;
