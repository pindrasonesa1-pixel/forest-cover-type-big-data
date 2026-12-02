# Data Directory

Direktori ini digunakan untuk mengorganisasi penyimpanan dataset dalam proyek analisis Big Data Forest Cover Type.

## Struktur Direktori

```text
data/
├── raw/
│   └── covtype.csv
├── clean/
└── analytics/
```

## Keterangan Direktori

| Direktori | Fungsi |
|---|---|
| `raw/` | Menyimpan dataset asli yang diperoleh dari sumber Kaggle tanpa perubahan. |
| `clean/` | Menyimpan dataset setelah melalui proses validasi dan pembersihan data. |
| `analytics/` | Menyimpan dataset hasil transformasi dan agregasi yang siap digunakan untuk analisis. |

## Kebijakan Penyimpanan Data

1. Dataset mentah tidak diubah agar tetap menjadi sumber data utama dan dapat digunakan untuk pemeriksaan integritas.
2. Dataset berukuran besar tidak diunggah ke repository GitHub.
3. File data disimpan pada Google Drive selama proses pengerjaan proyek.
4. Kode untuk akuisisi, pembersihan, dan transformasi data disimpan pada repository GitHub agar proses dapat direproduksi.

## Dataset yang Digunakan

**Forest Cover Type Dataset**

- Sumber: Kaggle
- Jumlah data: 581.012 baris
- Jumlah atribut: 55 kolom
- Format: CSV
- Nama file: `covtype.csv`

Sumber dataset: https://www.kaggle.com/datasets/uciml/forest-cover-type-dataset
