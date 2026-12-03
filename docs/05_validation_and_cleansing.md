# 05. Data Validation and Cleansing

## 1. Tujuan

Tahap validasi dan pembersihan data dilakukan untuk memastikan bahwa dataset Forest Cover Type memiliki struktur, kelengkapan, konsistensi, dan nilai yang sesuai untuk proses analisis Big Data.

## 2. Proses Validasi

Validasi dilakukan menggunakan Python dan Pandas melalui Google Colab dengan beberapa pemeriksaan berikut:

1. **Validasi struktur:** Memastikan jumlah baris dan kolom sesuai dengan dataset sumber.
2. **Validasi tipe data:** Memeriksa tipe data setiap atribut.
3. **Validasi missing values:** Mengidentifikasi nilai kosong pada setiap kolom.
4. **Validasi duplikasi:** Memeriksa keberadaan baris data duplikat.
5. **Validasi rentang nilai:** Memeriksa nilai minimum dan maksimum pada atribut numerik.
6. **Validasi indikator kategorikal:** Memeriksa konsistensi atribut Wilderness_Area dan Soil_Type.
7. **Validasi target:** Memastikan variabel Cover_Type memiliki tujuh kelas.

## 3. Hasil Validasi

Berdasarkan pemeriksaan dataset, diperoleh hasil berikut:

| Komponen | Hasil |
|---|---:|
| Jumlah baris | 581.012 |
| Jumlah kolom awal | 55 |
| Missing values | 0 |
| Baris duplikat | 0 |
| Tipe data | 55 kolom int64 |
| Jumlah kelas target | 7 |

Hasil pemeriksaan menunjukkan bahwa dataset tidak memiliki missing values maupun baris duplikat. Seluruh kolom terbaca sebagai integer (`int64`), termasuk atribut pengukuran, indikator biner, dan variabel target yang dikodekan dalam bentuk angka.

## 4. Proses Pembersihan Data

Pembersihan dilakukan dengan membuat salinan dataset ke dalam objek `df_clean`. Karena hasil validasi tidak menunjukkan missing values dan duplikasi, tidak diperlukan penghapusan baris maupun imputasi nilai.

Data hasil pembersihan kemudian disimpan dalam format CSV dengan nama `covtype_clean.csv`.

## 5. Hasil Pembersihan

Dataset tetap mempertahankan seluruh 581.012 baris dan 55 kolom. Dengan demikian, proses pembersihan tidak mengubah jumlah observasi maupun struktur atribut pada dataset awal.

## 6. Kesimpulan

Berdasarkan proses validasi dan pembersihan, dataset Forest Cover Type memenuhi pemeriksaan kelengkapan dan duplikasi. Dataset selanjutnya dapat digunakan untuk proses transformasi dan analisis, dengan tetap memperhatikan karakteristik tipe data serta distribusi kelas target.
