# BAB 2. IDENTIFIKASI DATA

## 2.1 Sumber Data

| Aspek | Keterangan |
|---|---|
| Nama dataset | Forest Cover Type Dataset (Covertype) |
| Penyedia | Kaggle, dengan sumber dataset asli UCI Machine Learning Repository |
| Tautan Kaggle | https://www.kaggle.com/datasets/uciml/forest-cover-type-dataset |
| Tautan sumber resmi | https://archive.ics.uci.edu/dataset/31/covertype |
| Lisensi sumber resmi | Creative Commons Attribution 4.0 International (CC BY 4.0) |
| Cakupan geografis | Roosevelt National Forest, Colorado, Amerika Serikat |
| Unit observasi | Petak kawasan hutan berukuran 30 × 30 meter |
| Rentang waktu | Tidak dinyatakan sebagai rentang waktu observasi dalam dokumentasi dataset |
| Format | CSV |
| Struktur | Data terstruktur |
| Jumlah observasi | 581.012 baris |
| Jumlah atribut | 55 kolom, terdiri atas 54 fitur dan 1 target |

Dataset Forest Cover Type berisi informasi kartografis dan karakteristik lingkungan yang digunakan untuk mengklasifikasikan tujuh jenis tutupan hutan. Data aktual jenis tutupan hutan diperoleh dari US Forest Service Region 2 Resource Information System, sedangkan variabel independennya berasal dari data US Geological Survey dan US Forest Service.

## 2.2 Bukti Karakteristik 5V

| V | Bukti pada Dataset | Memenuhi |
|---|---|---|
| Volume | Dataset memiliki 581.012 baris dengan ukuran file CSV sekitar 71,69 MB. Jumlah baris telah melampaui batas minimum 500.000 baris. | Ya |
| Velocity | Dataset merupakan data statis yang diperoleh melalui proses unduhan atau batch. Tidak terdapat pembaruan streaming secara real-time dalam proyek ini. | Terbatas |
| Variety | Dataset memiliki fitur pengukuran kuantitatif, indikator biner untuk wilayah wilderness dan jenis tanah, serta target kategorikal yang dikodekan sebagai angka. Kolom CSV tersimpan dalam tipe integer. | Keragaman semantik atribut tersedia; tipe fisik perlu dicatat secara terbatas |
| Veracity | Pemeriksaan awal terhadap file menemukan 0 nilai kosong dan 0 baris duplikat. Pemeriksaan validitas rentang dan konsistensi nilai akan dilakukan pada tahap validasi dan pembersihan. | Baik berdasarkan pemeriksaan awal |
| Value | Dataset dapat digunakan untuk mengeksplorasi distribusi tujuh kelas tutupan hutan dan membandingkan karakteristik geografis serta topografi pada masing-masing kelas. | Ya |

## 2.3 Data Dictionary Awal

Data dictionary awal dikelompokkan berdasarkan fungsi atribut sebagai berikut.

| Kelompok | Nama Kolom | Tipe Data | Deskripsi |
|---|---|---|---|
| Topografi | Elevation | Integer | Ketinggian wilayah dalam meter |
| Topografi | Aspect | Integer | Arah lereng dalam derajat azimut |
| Topografi | Slope | Integer | Kemiringan lereng dalam derajat |
| Hidrologi | Horizontal_Distance_To_Hydrology | Integer | Jarak horizontal ke fitur air permukaan terdekat dalam meter |
| Hidrologi | Vertical_Distance_To_Hydrology | Integer | Jarak vertikal ke fitur air permukaan terdekat dalam meter |
| Aksesibilitas | Horizontal_Distance_To_Roadways | Integer | Jarak horizontal ke jalan terdekat dalam meter |
| Hillshade | Hillshade_9am | Integer | Indeks hillshade pukul 09.00 |
| Hillshade | Hillshade_Noon | Integer | Indeks hillshade tengah hari |
| Hillshade | Hillshade_3pm | Integer | Indeks hillshade pukul 15.00 |
| Kebakaran | Horizontal_Distance_To_Fire_Points | Integer | Jarak horizontal ke titik awal kebakaran terdekat dalam meter |
| Wilderness | Wilderness_Area1–Wilderness_Area4 | Integer (biner) | Indikator keanggotaan pada empat kawasan wilderness |
| Jenis tanah | Soil_Type1–Soil_Type40 | Integer (biner) | Indikator kategori jenis tanah |
| Target | Cover_Type | Integer (kategori) | Kode kelas tutupan hutan, bernilai 1–7 |

Keterangan kelas target:

| Kode | Jenis Tutupan Hutan |
|---|---|
| 1 | Spruce/Fir |
| 2 | Lodgepole Pine |
| 3 | Ponderosa Pine |
| 4 | Cottonwood/Willow |
| 5 | Aspen |
| 6 | Douglas-fir |
| 7 | Krummholz |

Secara keseluruhan, data dictionary mencakup 55 kolom, yaitu 10 atribut pengukuran lingkungan, 4 indikator wilderness, 40 indikator jenis tanah, dan 1 atribut target.

## 2.4 Aspek Legal dan Etika

Dataset Covertype pada UCI Machine Learning Repository menggunakan lisensi Creative Commons Attribution 4.0 International (CC BY 4.0). Lisensi tersebut mengizinkan penggunaan, pembagian, dan adaptasi dataset dengan tetap memberikan atribusi kepada sumber aslinya.

Proyek ini menggunakan data lingkungan dan karakteristik kawasan hutan, bukan data identitas individu. Oleh karena itu, dataset yang digunakan tidak memuat informasi pribadi yang secara langsung mengidentifikasi seseorang. Meskipun demikian, hasil analisis tetap perlu disajikan secara bertanggung jawab dengan memperhatikan keterbatasan cakupan geografis dan karakteristik data.

Analisis dalam proyek ini dibatasi pada eksplorasi pola dan perbandingan karakteristik lingkungan berdasarkan data yang tersedia. Hasil analisis tidak secara langsung membuktikan hubungan sebab-akibat dan tidak boleh digeneralisasikan ke seluruh kawasan hutan tanpa validasi tambahan.

**Referensi sumber dataset:**

Blackard, J. (1998). *Covertype* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C50K5N
