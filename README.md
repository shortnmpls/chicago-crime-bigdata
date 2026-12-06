# Analisis Pola Spasial-Temporal dan Faktor Penangkapan pada Data Kejahatan Kota Chicago

Project individu mata kuliah Analisis Big Data. Mengikuti sembilan tahap siklus
analitik big data, Jalur A: Python + BigQuery + Looker Studio.

- **Nama / NIM:** Andi Muhammad Alfaridizi / 09021282328041
- **Dosen pengampu:** Mukhlis Febriady, M.Kom.
- **Dataset:** Crimes - 2001 to Present, City of Chicago (`bigquery-public-data.chicago_crime.crime`)
- **Dashboard:** https://datastudio.google.com/reporting/5fa33835-4b5d-4b6e-b6ea-eb005b3991ad
- **Laporan:** Analisis Pola Spasial-Temporal dan Faktor Penangkapan pada Data Kejahatan Kota Chicago Menggunakan BigQuery dan Looker Studio

## Struktur Repository

| Folder | Tahap | Isi |
| --- | --- | --- |
| `01_problem_definition/` | 1 | Rumusan masalah, Q1-Q3, KPI |
| `02_data_identification/` | 2 | Profil sumber, bukti 5V |
| `03_acquisition/` | 3 | Salinan data mentah dan penyaringan awal |
| `04_storage/` | 4 | Skema tabel, partisi, cluster, bukti penyimpanan |
| `05_cleaning/` | 5 | Profiling, pembersihan, pencatat log (`run_cleaning.py`) |
| `06_aggregation/` | 6 | Tabel referensi, fitur turunan, tabel analitik |
| `07_analysis/` | 7 | Delapan analisis (A1-A8), uji performa, model |
| `08_visualization/` | 8 | Tabel agregat dashboard, tangkapan layar |
| `09_insights/` | 9 | Insight dan rekomendasi |

## Prasyarat

1. Akun Google Cloud dengan BigQuery aktif (tingkat gratis cukup).
2. Python 3.10+ dan `pip install -r requirements.txt`.
3. Autentikasi: `gcloud auth application-default login`.
   **Jangan menyimpan kunci akun layanan di repository ini.**

## Langkah Menjalankan Ulang

Ganti `PROJECT_ID` pada semua skrip (atau pada `run_cleaning.py`), lalu jalankan
berurutan:

1. `03_acquisition/acquire.sql`, lalu `filter.sql`
2. `04_storage/create_tables.sql`, lalu `verify.sql`
3. `05_cleaning/profiling.sql`, `clean.sql`, lalu ulangi profiling pada `crime_clean`
4. `06_aggregation/dim_tables.sql`, lalu `analytics.sql`
5. `07_analysis/A1` sampai `A8`, lalu `performa_uji.sql` (cache dimatikan)
6. `08_visualization/agg_segmen.sql`, lalu hubungkan tabel agregat ke Looker Studio

Contoh menjalankan dan mencatat log dari Python:

```bash
python 05_cleaning/run_cleaning.py 05_cleaning/clean.sql
```

## Catatan Data dan Etika

- Data bersumber dari portal data terbuka Kota Chicago; ikuti ketentuan penggunaan
  penyedia. Data mentah tidak disimpan di repository ini, melainkan di BigQuery.
- Alamat pada data sudah disamarkan pada tingkat blok; analisis hanya agregat.
- Arrest rate dibaca sebagai penanda pola penindakan, bukan ukuran keberhasilan
  atau tingkat bahaya suatu wilayah.
