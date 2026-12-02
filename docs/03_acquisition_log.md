# 03. Acquisition Log

## 1. Informasi Akuisisi

Dataset yang digunakan dalam proyek ini adalah Forest Cover Type Dataset. Dataset diperoleh melalui Kaggle dan disimpan pada Google Drive sebagai data mentah (*raw data*) dengan nama `covtype.csv`.

Proses akuisisi dilakukan menggunakan Google Colab dan Google Drive. File disimpan tanpa melakukan perubahan terhadap isi maupun struktur data aslinya.

## 2. Hasil Pemeriksaan File

Berdasarkan proses pemeriksaan menggunakan Python, diperoleh informasi berikut:

| Komponen | Hasil |
|---|---|
| Nama file | `covtype.csv` |
| Jumlah baris | 581.012 |
| Jumlah kolom | 55 |
| Ukuran file | 71,69 MB |
| Format | CSV |
| Waktu pemeriksaan | 2 Desember 2026, 15:49:55 |
| Metode pemeriksaan integritas | SHA-256 |

**SHA-256:**

`ea35ca6820fcbe0bdc6707e9ed31e11a9de84f07d88da73b511c737383c271a6`

## 3. Lokasi Penyimpanan

Data mentah disimpan pada struktur direktori Google Drive berikut:

```text
Forest_Cover_Type_Big_Data/
└── data/
    ├── raw/
    │   └── covtype.csv
    ├── clean/
    └── analytics/
```

File `covtype.csv` ditempatkan pada direktori `data/raw/` sebagai sumber data utama untuk tahapan pengolahan berikutnya.

## 4. Perlakuan terhadap Data Mentah

Pada tahap akuisisi ini, tidak dilakukan pembersihan, penghapusan baris, pengubahan nilai, maupun transformasi atribut. Data disimpan dalam kondisi awal agar dapat digunakan sebagai pembanding pada tahap validasi dan pembersihan data.

Nilai hash SHA-256 dicatat sebagai sidik digital file untuk membantu pemeriksaan integritas data pada proses selanjutnya.

## 5. Kesimpulan

Proses akuisisi dataset berhasil dilakukan. File berhasil dimuat melalui Google Colab dengan jumlah 581.012 baris dan 55 kolom serta ukuran 71,69 MB. Data mentah telah ditempatkan pada direktori penyimpanan yang telah ditentukan dan siap digunakan untuk tahap ekstraksi, penyimpanan, validasi, serta pembersihan data.
