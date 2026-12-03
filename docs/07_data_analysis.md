# 07. Data Analysis

## 1. Tujuan

Tahap analisis data dilakukan menggunakan Google BigQuery dan SQL untuk mengidentifikasi distribusi jenis tutupan hutan serta keterkaitannya dengan karakteristik geografis, topografi, hidrologi, jarak, wilayah, dan jenis tanah.

Analisis menggunakan tabel `myprojek1-515007.forest_cover_analytics.covtype_transformed`.

## 2. Rancangan Analisis

Project ini melaksanakan delapan analisis SQL yang disimpan secara terpisah pada folder `sql/`.

| Kode | Nama File SQL | Fokus Analisis |
|---|---|---|
| Q01 | 01_cover_type_distribution.sql | Distribusi jumlah dan persentase jenis tutupan hutan |
| Q02 | 02_topography_analysis.sql | Karakteristik topografi berdasarkan jenis tutupan hutan |
| Q03 | 03_elevation_distribution.sql | Distribusi tutupan hutan berdasarkan kelompok elevasi |
| Q04 | 04_slope_distribution.sql | Distribusi tutupan hutan berdasarkan kelompok kemiringan |
| Q05 | 05_hydrology_analysis.sql | Hubungan karakteristik jarak hidrologi dengan jenis tutupan hutan |
| Q06 | 06_road_fire_analysis.sql | Karakteristik jarak terhadap jalan dan titik kebakaran |
| Q07 | 07_wilderness_analysis.sql | Distribusi tutupan hutan berdasarkan kawasan wilderness |
| Q08 | 08_soil_type_analysis.sql | Distribusi tutupan hutan berdasarkan jenis tanah |

## 3. Hasil Analisis Utama

### 3.1 Distribusi Jenis Tutupan Hutan

Hasil Q01 menunjukkan bahwa kelas Lodgepole Pine memiliki jumlah observasi terbesar, yaitu 283.301 atau 48,76%. Kelas Spruce/Fir berada di urutan kedua dengan 211.840 observasi atau 36,46%.

Kedua kelas tersebut mencakup sekitar 85,22% dari keseluruhan observasi. Sementara itu, Cottonwood/Willow merupakan kelas dengan jumlah observasi paling sedikit, yaitu 2.747 atau 0,47%.

### 3.2 Karakteristik Elevasi dan Kemiringan

Analisis Q03 menunjukkan bahwa kelompok elevasi Sangat Tinggi memiliki 287.007 observasi, sedangkan kelompok Tinggi memiliki 252.947 observasi.

Pada analisis Q04, kelompok kemiringan Agak Miring memiliki 297.442 observasi dan kelompok Miring memiliki 220.218 observasi. Hasil ini menunjukkan bahwa sebagian besar observasi berada pada kelompok elevasi dan kemiringan tersebut berdasarkan kategori operasional yang digunakan.

### 3.3 Karakteristik Hidrologi

Q05 digunakan untuk membandingkan rata-rata jarak horizontal dan vertikal terhadap sumber hidrologi pada setiap jenis tutupan hutan. Hasil analisis memperlihatkan variasi karakteristik jarak antarjenis tutupan hutan.

### 3.4 Kawasan Wilderness dan Jenis Tanah

Q07 menganalisis distribusi tutupan hutan pada empat indikator kawasan wilderness. Q08 menganalisis distribusi tutupan hutan berdasarkan indikator jenis tanah.

Hasil Q08 memperlihatkan bahwa komposisi jenis tutupan hutan dapat berbeda pada jenis tanah yang berbeda. Sebagai contoh, pada Soil_Type3, Ponderosa Pine memiliki proporsi sekitar 48,99% dalam kelompok tersebut.

## 4. Evaluasi Performa Query

Seluruh delapan query dijalankan melalui Google BigQuery. Ringkasan waktu eksekusi dan slot time berdasarkan catatan hasil eksekusi adalah sebagai berikut.

| Query | Waktu Eksekusi | Slot Time |
|---|---:|---:|
| Q01 | 182 ms | 42 ms |
| Q02 | 376 ms | 347 ms |
| Q03 | 173 ms | 35 ms |
| Q04 | 169 ms | 45 ms |
| Q05 | 539 ms | 429 ms |
| Q06 | 566 ms | 375 ms |
| Q07 | 197 ms | 56 ms |
| Q08 | 1.958 ms | 6.164 ms |

Seluruh query tercatat tidak mengalami data spill. Q08 memiliki waktu eksekusi dan slot time paling tinggi di antara delapan query yang diuji.

Waktu eksekusi merupakan durasi penyelesaian query, sedangkan slot time menunjukkan akumulasi waktu pemrosesan komputasi BigQuery. Keduanya tidak dapat diperlakukan sebagai metrik yang sama.

## 5. Penyimpanan Hasil dan Bukti

Seluruh query disimpan dalam folder `sql/` pada repository GitHub. Tangkapan layar kode, hasil query, dan informasi performa disimpan pada Google Drive dalam folder dokumentasi BigQuery.

## 6. Kesimpulan

Delapan analisis SQL memberikan gambaran mengenai distribusi jenis tutupan hutan dan karakteristik lingkungan yang menyertainya. Hasil analisis digunakan sebagai dasar penyusunan insight, rekomendasi, dan visualisasi pada dashboard.
