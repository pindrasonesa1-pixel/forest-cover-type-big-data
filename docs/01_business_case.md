# BAB 1. EVALUASI KASUS DAN DEFINISI MASALAH

## 1.1 Latar Belakang

Hutan merupakan ekosistem penting yang memiliki fungsi ekologis, ekonomi, dan lingkungan. Karakteristik suatu kawasan hutan dapat dipengaruhi oleh berbagai kondisi geografis dan topografi, seperti ketinggian wilayah, kemiringan lereng, arah lereng, jarak terhadap sumber air, serta jarak terhadap akses jalan. Perbedaan karakteristik lingkungan tersebut dapat digunakan untuk mengeksplorasi pola distribusi jenis tutupan hutan.

Dalam analisis berbasis data, pemanfaatan dataset berukuran besar memungkinkan identifikasi pola dan perbandingan karakteristik lingkungan secara lebih sistematis. Salah satu dataset yang dapat digunakan adalah *Forest Cover Type Dataset*, yang memuat informasi kondisi geografis dan topografi kawasan hutan di Roosevelt National Forest, Colorado, Amerika Serikat.

Dataset tersebut terdiri atas 581.012 observasi dan 55 atribut, yang mencakup 54 atribut prediktor serta satu atribut target, yaitu `Cover_Type`. Atribut prediktor meliputi informasi elevasi, aspek, kemiringan, jarak terhadap hidrologi dan jalan, karakteristik hillshade, indikator kawasan wilderness, serta indikator jenis tanah. Sementara itu, atribut `Cover_Type` menunjukkan kategori tutupan hutan yang dikelompokkan ke dalam tujuh kelas.

Banyaknya observasi dan atribut memungkinkan dilakukannya analisis untuk memahami distribusi jenis tutupan hutan serta membandingkan karakteristik geografis dan topografi pada setiap kelas. Oleh karena itu, diperlukan pendekatan pengolahan dan analisis data yang terstruktur agar informasi tersebut dapat dikelola, diolah, dan disajikan secara informatif.

Proyek ini menerapkan pendekatan Big Data menggunakan Python untuk akuisisi dan pengolahan awal data, Google BigQuery untuk penyimpanan serta analisis menggunakan SQL, dan Looker Studio untuk menyajikan hasil analisis dalam bentuk dashboard interaktif. Melalui pendekatan tersebut, proyek ini diharapkan dapat menghasilkan gambaran kuantitatif mengenai hubungan pola karakteristik lingkungan dengan distribusi jenis tutupan hutan berdasarkan dataset yang digunakan.

## 1.2 Pertanyaan Analisis dan Indikator

| Kode | Pertanyaan Analisis | KPI / Metrik | Jenis Analisis |
|---|---|---|---|
| Q1 | Bagaimana distribusi jumlah dan persentase setiap jenis tutupan hutan dalam dataset? | Jumlah observasi dan persentase setiap kelas `Cover_Type` | Deskriptif |
| Q2 | Bagaimana karakteristik elevasi dan kemiringan lereng pada setiap jenis tutupan hutan? | Rata-rata, median, minimum, maksimum, dan standar deviasi elevasi serta slope | Deskriptif |
| Q3 | Bagaimana perbedaan karakteristik geografis dan topografi di antara tujuh kelas tutupan hutan? | Ringkasan statistik dan perbandingan distribusi atribut lingkungan berdasarkan kelas | Diagnostik |
| Q4 | Bagaimana pola distribusi jenis tutupan hutan berdasarkan kelompok elevasi dan kemiringan lereng? | Jumlah dan persentase kelas tutupan hutan pada setiap kelompok elevasi dan slope | Diagnostik |

## 1.3 Tujuan dan Manfaat

### Tujuan

1. Mengidentifikasi distribusi jumlah dan persentase tujuh kelas tutupan hutan berdasarkan dataset Forest Cover Type.
2. Mendeskripsikan karakteristik geografis dan topografi berdasarkan atribut lingkungan yang tersedia.
3. Membandingkan karakteristik lingkungan pada setiap kelas tutupan hutan.
4. Menganalisis pola distribusi kelas tutupan hutan berdasarkan kelompok elevasi dan kemiringan lereng.
5. Mengimplementasikan alur pengolahan dan analisis Big Data menggunakan Python, Google BigQuery, dan Looker Studio.

### Manfaat

Proyek ini diharapkan memberikan gambaran kuantitatif mengenai karakteristik lingkungan dan distribusi jenis tutupan hutan berdasarkan data yang tersedia. Hasil analisis dapat menjadi bahan eksplorasi informasi bagi pihak yang mempelajari karakteristik kawasan hutan, sekaligus menjadi contoh penerapan teknologi Big Data untuk mengolah, menganalisis, dan menyajikan data berukuran besar secara sistematis.

## 1.4 Justifikasi Pendekatan Big Data

Pemilihan pendekatan Big Data didasarkan pada ukuran dan struktur dataset serta kebutuhan pengolahan dan analisis yang dapat direproduksi. Dataset Forest Cover Type memiliki 581.012 baris dan 55 kolom dengan ukuran berkas CSV sekitar 71,69 MB. Jumlah observasi tersebut telah memenuhi ketentuan minimal 500.000 baris dalam tugas proyek individu.

| Pertimbangan | Penjelasan |
|---|---|
| Ukuran data dan laju pertumbuhan | Dataset terdiri atas 581.012 baris dan 55 kolom. Dataset merupakan data statis yang diperoleh dari sumber publik, sehingga tidak memiliki aliran pembaruan secara real-time dalam proyek ini. |
| Keterbatasan alat konvensional | Pengolahan menggunakan spreadsheet secara manual kurang efisien untuk analisis berulang terhadap seluruh observasi. Pandas masih dapat digunakan untuk memproses dataset ini pada perangkat yang memadai, tetapi proses analisis berbasis SQL dan pengelolaan data terpusat diperlukan untuk menunjukkan alur kerja cloud analytics. |
| Manfaat platform yang dipilih | Python digunakan untuk akuisisi, profiling, validasi, dan pengolahan awal. Google BigQuery digunakan untuk penyimpanan serta analisis menggunakan SQL. Looker Studio digunakan untuk menyajikan hasil analisis melalui dashboard interaktif. |
| Biaya dan kelayakan | Implementasi memanfaatkan layanan dan kuota yang tersedia pada akun Google Cloud. Penggunaan BigQuery perlu memperhatikan batas kuota, kapasitas penyimpanan, estimasi pemrosesan query, serta kemungkinan biaya layanan. |

Dengan demikian, penggunaan teknologi Big Data dalam proyek ini tidak hanya didasarkan pada jumlah observasi, tetapi juga pada penerapan alur pengelolaan data berbasis cloud yang terstruktur, terdokumentasi, dan dapat direproduksi.
