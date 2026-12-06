# Tahap 1. Evaluasi Kasus dan Definisi Masalah

Isi ringkas dari Bab 1 laporan: 

Latar Belakang
Sumber daya keamanan sebuah kota selalu terbatas, sementara kejahatan tidak tersebar merata di ruang dan waktu. Kajian tentang konsentrasi kejahatan menunjukkan bahwa sebagian besar insiden berkumpul pada sebagian kecil lokasi (Weisburd, 2015), dan pemetaan titik rawan terbukti cukup berguna untuk memperkirakan sebaran kejahatan berikutnya (Chainey et al., 2008). Karena itu, mengetahui kapan dan di mana insiden banyak terjadi menjadi dasar yang masuk akal bagi penentuan jadwal dan wilayah patroli.
Kota Chicago menerbitkan catatan insiden kejahatan yang dilaporkan sejak 2001, diambil dari sistem CLEAR milik Chicago Police Department dan dipublikasikan di portal data kota (City of Chicago, n.d.). Salinannya tersedia sebagai tabel publik di Google BigQuery (Google Cloud, n.d.-b). Setiap catatan memuat waktu, jenis kejahatan, tipe lokasi, wilayah administratif, koordinat tersamar, serta penanda penangkapan dan kekerasan domestik. Rentang lebih dari dua dekade memungkinkan pembacaan tren jangka panjang, termasuk masa pandemi.
Selain frekuensi, proporsi insiden yang berujung penangkapan (arrest rate) juga menarik karena berbeda antarjenis kejahatan dan antarwilayah. Angka ini perlu dibaca hati-hati: data hanya merekam kejahatan yang dilaporkan dan dicatat, dan hasil yang dibangun dari catatan kepolisian dapat mewarisi bias praktik penegakan hukum (Lum & Isaac, 2016). Karena itu arrest rate diposisikan sebagai indikator deskriptif pola penindakan, bukan ukuran keberhasilan polisi atau tingkat bahaya suatu wilayah. Pengerjaan mengikuti sembilan tahap siklus analitik big data (Erl et al., 2016).

Justifikasi Pendekatan Big Data
| Pertimbangan | Penjelasan |
| --- | --- |
| Ukuran data dan laju pertumbuhan | 8.692.175 baris, 22 kolom dan terus bertambah. |
| Keterbatasan alat konvensional | Satu lembar Excel hanya menampung 1.048.576 baris. Pandas memuat data ke memori satu mesin, sehingga rawan kehabisan memori pada laptop kecil dan lambat untuk agregasi berulang. |
| Manfaat platform yang dipilih | BigQuery menjalankan SQL terdistribusi tanpa kelola server, mendukung partisi dan clustering (Google Cloud, n.d.-e), BigQuery ML untuk pemodelan dengan SQL (Google Cloud, n.d.-c), dan terhubung ke Looker Studio. |
| Biaya dan kelayakan	Tingkat gratis BigQuery mencakup 1 TiB pemrosesan query dan 10 GiB penyimpanan per bulan (Google Cloud, n.d.-a). Ukuran tabel ukuran 1,7 GB jauh di bawah batas, dan pemilihan kolom serta filter partisi menekan data yang dipindai. |


| No | Pertanyaan | KPI | Jenis |
| --- | --- | --- | --- |
| Q1 | Pola kejahatan menurut waktu dan wilayah | Jumlah insiden, YoY, insiden per distrik | Deskriptif |
| Q2 | Jenis, wilayah, dan tipe lokasi dengan arrest rate tertinggi dan terendah | Arrest rate (%) | Diagnostik |
| Q3 | Keterperkirakan penangkapan dari atribut insiden | ROC AUC, precision, recall | Prediktif |
