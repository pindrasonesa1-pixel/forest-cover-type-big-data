# 09. PEMANFAATAN HASIL ANALISIS (UTILIZATION)

## 9.1 Ringkasan Hasil Analisis

Analisis terhadap dataset Forest Cover Type menghasilkan beberapa temuan mengenai distribusi jenis tutupan hutan berdasarkan karakteristik topografi, jarak terhadap sumber hidrologi, wilayah wilderness, dan tipe tanah. Analisis dilakukan menggunakan Google BigQuery melalui delapan query SQL (Q01–Q08), serta disajikan secara visual melalui Looker Studio.

## 9.2 Insight Utama

**1. Distribusi jenis tutupan hutan tidak merata**

Lodgepole Pine merupakan jenis tutupan hutan dengan jumlah observasi terbesar, yaitu 283.301 (48,76%), diikuti Spruce/Fir sebanyak 211.840 (36,46%). Kedua jenis tersebut mencakup sekitar 85,22% dari keseluruhan observasi. Kondisi ini menunjukkan ketidakseimbangan distribusi kelas tutupan hutan.

**2. Distribusi tutupan hutan berbeda berdasarkan kelompok elevasi**

Kelompok elevasi Sangat Tinggi memiliki 287.007 observasi, sedangkan kelompok Tinggi memiliki 252.947 observasi. Kelompok Menengah dan Rendah masing-masing memiliki 39.800 dan 1.258 observasi. Perbedaan ini menunjukkan bahwa data tutupan hutan lebih banyak ditemukan pada kelompok elevasi yang lebih tinggi dalam dataset.

**3. Kelompok kemiringan memiliki distribusi observasi yang berbeda**

Kelompok Agak Miring memiliki 297.442 observasi dan kelompok Miring sebanyak 220.218 observasi. Sementara itu, kelompok Datar-Landai memiliki 40.026 observasi dan kelompok Curam sebanyak 23.326 observasi. Hal ini menggambarkan variasi karakteristik kemiringan pada area pengamatan.

**4. Jarak terhadap sumber hidrologi bervariasi antarjenis tutupan hutan**

Hasil agregasi menunjukkan adanya perbedaan rata-rata jarak horizontal dan vertikal terhadap sumber hidrologi pada setiap jenis tutupan hutan. Krummholz memiliki rata-rata jarak horizontal tertinggi, yaitu 356,99, sedangkan Cottonwood/Willow memiliki rata-rata terendah, yaitu 106,93. Temuan ini menggambarkan variasi posisi relatif jenis tutupan hutan terhadap sumber hidrologi.

**5. Distribusi tutupan hutan berbeda antarwilayah wilderness**

Wilderness Area 1 memiliki 260.796 observasi, Wilderness Area 2 sebanyak 29.884, Wilderness Area 3 sebanyak 253.364, dan Wilderness Area 4 sebanyak 36.968. Jenis tutupan hutan yang dominan juga berbeda antarwilayah. Hal ini menunjukkan adanya variasi komposisi tutupan hutan pada masing-masing wilayah wilderness.

**6. Komposisi jenis tutupan hutan bervariasi berdasarkan tipe tanah**

Hasil Q08 memperlihatkan bahwa proporsi jenis tutupan hutan tidak sama pada setiap tipe tanah. Sebagai contoh, pada Soil_Type3, Ponderosa Pine memiliki proporsi 48,99%, sedangkan pada Soil_Type4 proporsinya mencapai 60,51%. Dengan demikian, tipe tanah dapat digunakan sebagai salah satu variabel untuk menganalisis variasi distribusi jenis tutupan hutan.

## 9.3 Rekomendasi Pemanfaatan

Berdasarkan hasil analisis, rekomendasi yang dapat diberikan adalah:

1. Menggunakan informasi distribusi jenis tutupan hutan sebagai dasar gambaran komposisi tutupan hutan pada dataset.
2. Mempertimbangkan karakteristik elevasi dan kemiringan dalam analisis kondisi lingkungan hutan.
3. Melakukan analisis lebih lanjut terhadap perbedaan komposisi tutupan hutan antarwilayah wilderness.
4. Memanfaatkan informasi jarak terhadap sumber hidrologi sebagai variabel pendukung dalam kajian karakteristik lingkungan.
5. Memperhatikan variasi tipe tanah ketika melakukan analisis distribusi jenis tutupan hutan.
6. Mempertimbangkan ketidakseimbangan jumlah observasi antarkelas apabila dataset digunakan untuk pengembangan model klasifikasi.

## 9.4 Keterbatasan Analisis

Analisis ini memiliki beberapa keterbatasan. Pertama, dataset hanya merepresentasikan area pengamatan di Roosevelt National Forest, Colorado, sehingga hasilnya tidak dapat langsung digeneralisasikan ke seluruh kawasan hutan. Kedua, analisis yang dilakukan bersifat deskriptif dan diagnostik berbasis agregasi, sehingga tidak membuktikan hubungan sebab-akibat antara karakteristik lingkungan dan jenis tutupan hutan. Ketiga, distribusi kelas target tidak seimbang, terutama pada kelas Cottonwood/Willow. Keempat, pengelompokan elevasi dan kemiringan menggunakan batas kategori operasional untuk kebutuhan analisis, bukan klasifikasi ekologis resmi.

## 9.5 Kesimpulan Pemanfaatan

Hasil analisis Big Data menunjukkan bahwa distribusi jenis tutupan hutan memiliki variasi berdasarkan karakteristik elevasi, kemiringan, jarak terhadap sumber hidrologi, wilayah wilderness, dan tipe tanah. Penggunaan Google BigQuery membantu melakukan pengolahan serta agregasi data dalam jumlah besar, sedangkan Looker Studio mempermudah penyajian hasil analisis melalui dashboard interaktif. Hasil ini dapat dimanfaatkan sebagai gambaran awal untuk mendukung kajian karakteristik lingkungan dan distribusi tutupan hutan, dengan tetap memperhatikan keterbatasan dataset dan metode analisis.
