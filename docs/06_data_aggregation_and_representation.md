# 06. Data Aggregation and Representation

## 1. Tujuan

Tahap agregasi dan representasi data bertujuan menyiapkan dataset agar dapat digunakan untuk analisis lanjutan melalui Google BigQuery. Proses ini mencakup pembentukan fitur turunan, penentuan granularitas data, serta penyusunan tabel analitik.

## 2. Pembentukan Fitur Turunan

Pada tahap transformasi menggunakan Python dan Pandas, beberapa fitur baru dibentuk untuk mempermudah interpretasi karakteristik lingkungan.

| Fitur Baru | Dasar Pembentukan | Tujuan |
|---|---|---|
| Elevation_Group | Pengelompokan nilai Elevation ke dalam empat kategori | Membandingkan distribusi tutupan hutan berdasarkan kelompok elevasi |
| Slope_Group | Pengelompokan nilai Slope ke dalam empat kategori | Menganalisis distribusi tutupan hutan berdasarkan kemiringan |
| Cover_Type_Name | Pemetaan kode Cover_Type menjadi nama kelas tutupan hutan | Mempermudah interpretasi hasil analisis |

Pengelompokan elevasi menggunakan batas 2.000, 2.500, dan 3.000 meter. Pengelompokan kemiringan menggunakan batas 5, 15, dan 30 derajat. Batas tersebut merupakan kategori operasional untuk kebutuhan analisis dalam project ini, bukan klasifikasi ekologis resmi.

## 3. Integrasi Data

Analisis menggunakan satu tabel utama, yaitu `covtype_transformed`. Tabel tersebut telah memuat atribut lingkungan, indikator wilayah, indikator jenis tanah, variabel target, dan fitur turunan.

Oleh karena itu, proses JOIN dengan tabel eksternal tidak dilakukan. Seluruh atribut yang dibutuhkan telah tersedia dalam satu tabel analitik.

## 4. Desain Tabel Analitik

| Aspek | Keterangan |
|---|---|
| Nama tabel | covtype_transformed |
| Platform | Google BigQuery |
| Project | myprojek1-515007 |
| Dataset BigQuery | forest_cover_analytics |
| Granularitas | Satu baris mewakili satu observasi petak hutan |
| Jumlah baris | 581.012 |
| Jumlah kolom | 58 |
| Format sumber | CSV |
| Partisi | Tidak diterapkan |
| Clustering | Tidak diterapkan |

Tabel disimpan sebagai tabel native BigQuery. Partisi dan clustering belum diterapkan karena analisis project menggunakan satu tabel berukuran relatif terbatas dan belum memerlukan optimasi tersebut.

## 5. Hasil Transformasi dan Representasi

Dataset awal memiliki 581.012 baris dan 55 kolom. Setelah transformasi, dataset memiliki 581.012 baris dan 58 kolom. Tiga kolom tambahan berasal dari fitur turunan yang telah dijelaskan sebelumnya.

Hasil transformasi disimpan dengan nama `covtype_transformed.csv` dan digunakan sebagai sumber data untuk proses analisis SQL serta dashboard.

## 6. Kesimpulan

Tahap agregasi dan representasi menghasilkan tabel analitik yang telah dilengkapi fitur turunan dan siap digunakan untuk analisis. Struktur data dipertahankan pada tingkat satu observasi petak hutan sehingga karakteristik setiap observasi tetap dapat dianalisis.
