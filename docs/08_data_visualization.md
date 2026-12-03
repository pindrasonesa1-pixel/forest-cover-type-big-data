# 08. Data Visualization

## 1. Tujuan

Tahap visualisasi bertujuan menyajikan hasil analisis dalam bentuk dashboard interaktif agar distribusi jenis tutupan hutan dan karakteristik lingkungan dapat dipahami dengan lebih mudah.

Visualisasi dibuat menggunakan Google Looker Studio dengan sumber data dari Google BigQuery.

## 2. Sumber Data dan Platform

| Komponen | Keterangan |
|---|---|
| Platform visualisasi | Google Looker Studio |
| Sumber data | Google BigQuery |
| Project | myprojek1-515007 |
| Dataset | forest_cover_analytics |
| Tabel | covtype_transformed |
| Jumlah visualisasi | 6 |
| Jumlah halaman | 2 |

## 3. Rancangan Visualisasi

Dashboard terdiri atas enam visualisasi yang dibagi ke dalam dua halaman.

| No. | Nama Visualisasi | Informasi yang Disajikan |
|---|---|---|
| 1 | Distribusi Jenis Tutupan Hutan | Jumlah observasi setiap kelas tutupan hutan |
| 2 | Distribusi Observasi Berdasarkan Kelompok Elevasi | Jumlah observasi pada setiap kategori elevasi |
| 3 | Distribusi Observasi Berdasarkan Kelompok Kemiringan | Jumlah observasi pada setiap kategori kemiringan |
| 4 | Rata-Rata Elevasi Berdasarkan Jenis Tutupan Hutan | Perbandingan rata-rata elevasi setiap kelas |
| 5 | Rata-Rata Kemiringan Berdasarkan Jenis Tutupan Hutan | Perbandingan rata-rata kemiringan setiap kelas |
| 6 | Rata-Rata Jarak ke Sumber Hidrologi Berdasarkan Jenis Tutupan Hutan | Perbandingan rata-rata jarak horizontal ke sumber hidrologi |

## 4. Filter Interaktif

Dashboard menyediakan tiga filter interaktif:

1. Jenis Tutupan Hutan (`Cover_Type_Name`)
2. Kelompok Elevasi (`Elevation_Group`)
3. Kelompok Kemiringan (`Slope_Group`)

Filter tersebut memungkinkan pengguna memilih kategori tertentu dan melihat perubahan informasi pada visualisasi yang terhubung.

## 5. Pembagian Halaman Dashboard

**Halaman 1** menyajikan distribusi jenis tutupan hutan, distribusi kelompok elevasi, distribusi kelompok kemiringan, serta rata-rata elevasi berdasarkan jenis tutupan hutan.

**Halaman 2** menyajikan rata-rata kemiringan dan rata-rata jarak horizontal ke sumber hidrologi berdasarkan jenis tutupan hutan.

## 6. Tautan Dashboard

Dashboard dapat diakses melalui tautan berikut:

https://datastudio.google.com/s/oWmFwSMqKgE

Tautan telah diuji melalui jendela Incognito dan dapat dibuka tanpa login pada saat pengujian.

## 7. Kesimpulan

Dashboard berhasil menyajikan enam visualisasi interaktif yang bersumber dari tabel analitik BigQuery. Penggunaan filter membantu pengguna mengeksplorasi distribusi dan karakteristik lingkungan berdasarkan kategori yang dipilih.
