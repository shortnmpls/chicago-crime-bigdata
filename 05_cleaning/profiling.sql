-- Kelengkapan, keunikan, dan rentang nilai
SELECT
  COUNT(*)                                   AS jumlah_baris,
  COUNT(*) - COUNT(DISTINCT unique_key)      AS duplikat_unique_key,
  COUNTIF(unique_key IS NULL)                AS kosong_unique_key,
  COUNTIF(date IS NULL)                      AS kosong_date,
  COUNTIF(primary_type IS NULL)              AS kosong_primary_type,
  COUNTIF(location_description IS NULL)      AS kosong_lokasi_desc,
  COUNTIF(district IS NULL)                  AS kosong_district,
  COUNTIF(ward IS NULL)                      AS kosong_ward,
  COUNTIF(community_area IS NULL)            AS kosong_community_area,
  COUNTIF(latitude IS NULL
          OR longitude IS NULL)              AS kosong_koordinat,
  COUNTIF(date > CURRENT_TIMESTAMP())        AS tanggal_masa_depan,
  COUNTIF(year != EXTRACT(YEAR FROM date))   AS year_tidak_cocok,
  COUNTIF(latitude NOT BETWEEN 41.6 AND 42.1
       OR longitude NOT BETWEEN -88.0 AND -87.5) AS koordinat_di_luar_kota,
  COUNTIF(ward NOT BETWEEN 1 AND 50)         AS ward_di_luar_rentang,
  COUNTIF(community_area NOT BETWEEN 1 AND 77) AS ca_di_luar_rentang,
  COUNTIF(DIV(beat, 100) != district)        AS district_tidak_sesuai_beat
FROM `PROJECT_ID.chicago_crime_stg.crime_filtered`;

-- Daftar nilai kategori (cari varian penulisan)
SELECT primary_type, COUNT(*) AS n
FROM `PROJECT_ID.chicago_crime_stg.crime_filtered`
GROUP BY primary_type ORDER BY primary_type;
