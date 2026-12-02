# 04. Extraction and Storage Design

## 1. Tujuan

Tahap ekstraksi dan penyimpanan bertujuan untuk merancang alur pemindahan dataset Forest Cover Type dari penyimpanan lokal berbasis cloud menuju Google BigQuery. Rancangan ini disusun agar proses penyimpanan, pengolahan, dan analisis data dapat dilakukan secara terstruktur dan dapat direproduksi.

## 2. Arsitektur Pengolahan dan Penyimpanan Data

Arsitektur proyek menggunakan kombinasi Google Drive, Python/Google Colab, Google BigQuery, dan Looker Studio.

Alur pengolahan data:

1. Dataset diperoleh dari Kaggle dalam format CSV.
2. Dataset mentah disimpan pada Google Drive.
3. Python melalui Google Colab digunakan untuk membaca, memeriksa, memvalidasi, dan mengolah data.
4. Google BigQuery digunakan sebagai platform penyimpanan dan analisis data menggunakan SQL.
5. Looker Studio digunakan untuk menyajikan hasil analisis dalam bentuk dashboard interaktif.

## 3. Rancangan Lapisan Data

Penyimpanan data dirancang menggunakan tiga lapisan:

| Lapisan | Nama | Fungsi |
|---|---|---|
| Raw | `raw_covtype` | Menyimpan data hasil ekstraksi dalam kondisi awal sebagai salinan kerja dari dataset sumber. |
| Clean | `clean_covtype` | Menyimpan data setelah melalui proses validasi dan pembersihan. |
| Analytics | `analytics_covtype` | Menyimpan data hasil transformasi dan agregasi yang siap digunakan untuk analisis dan visualisasi. |

Setiap lapisan memiliki fungsi yang berbeda untuk menjaga keteraturan proses pengolahan dan memudahkan penelusuran perubahan data.

## 4. Rancangan Struktur Data

Dataset Forest Cover Type memiliki 55 atribut yang terdiri atas 54 atribut prediktor dan satu atribut target, yaitu `Cover_Type`.

Atribut mencakup informasi elevasi, aspek, kemiringan lereng, jarak terhadap unsur geografis, intensitas hillshade, indikator wilayah hutan belantara, indikator jenis tanah, dan kelas tutupan hutan.

Struktur kolom akan dipertahankan pada lapisan Raw. Penyesuaian tipe data dan pembentukan atribut turunan akan dilakukan pada tahap pengolahan berikutnya sesuai kebutuhan analisis.

## 5. Teknologi dan Format Penyimpanan

| Teknologi | Peran |
|---|---|
| Google Drive | Penyimpanan file dataset mentah. |
| Python dan Google Colab | Ekstraksi, pemeriksaan, validasi, dan transformasi data. |
| Google BigQuery | Penyimpanan data berbasis cloud dan pemrosesan analisis menggunakan SQL. |
| Looker Studio | Visualisasi dan penyajian hasil analisis. |
| GitHub | Penyimpanan kode, dokumentasi, dan riwayat perubahan proyek. |

Format CSV digunakan untuk menyimpan dataset mentah karena sesuai dengan format sumber. Pada BigQuery, data akan dimuat sebagai tabel terkelola agar dapat diakses dan dianalisis menggunakan SQL.

## 6. Pertimbangan Rancangan

Penggunaan Google BigQuery dipilih untuk mendukung pengelolaan data berbasis cloud dan analisis SQL. Pemisahan lapisan Raw, Clean, dan Analytics membantu menjaga keterlacakan proses pengolahan, membedakan data sumber dari data hasil pembersihan, serta mempersiapkan data untuk kebutuhan analisis dan visualisasi.

## 7. Kesimpulan

Rancangan penyimpanan menggunakan pendekatan tiga lapisan, yaitu Raw, Clean, dan Analytics. Google Drive digunakan untuk menyimpan dataset sumber, sedangkan BigQuery menjadi platform utama untuk pengelolaan dan analisis data. Rancangan ini menjadi dasar implementasi proses ekstraksi dan penyimpanan pada tahap berikutnya.
