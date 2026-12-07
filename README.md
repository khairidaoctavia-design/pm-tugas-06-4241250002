# TUGAS RUTIN 6
## Aplikasi Wisata Sumatera Utara (Responsif & Multi-Screen)

### A. Identitas Mahasiswa

Nama            : Khairida Octavia Ramadhani
NIM             : 4241250002
Program studi   : Ilmu Komputer
Mata kuliah     : Pemograman Mobile
Pertemuan       : 6
Tugas           : TR 6
Dosen pengampu  : Adidtya Perdana, S.T., M.Kom.
---

### B. Deskripsi Aplikasi

**Jelajah Sumut** merupakan aplikasi panduan wisata berbasis Flutter yang dirancang untuk memperkenalkan berbagai destinasi wisata di Sumatera Utara. Aplikasi ini menyediakan informasi enam destinasi, yaitu Danau Toba, Bukit Lawang, Berastagi, Istana Maimun, Air Terjun Sipiso-piso, dan Tangkahan.

Setiap destinasi dilengkapi dengan foto, nama, kabupaten/kota, kategori, deskripsi, serta informasi harga tiket. Pengguna dapat memilih salah satu destinasi untuk melihat informasi lebih lengkap melalui halaman detail.

Aplikasi dikembangkan menggunakan Flutter, Material Design 3, dan GoRouter. Selain navigasi multi-halaman, aplikasi menerapkan layout responsif agar susunan komponen dapat menyesuaikan ukuran layar ponsel maupun tablet.

---

### C. Screenshot Aplikasi

#### 1. Tampilan Halaman Katalog pada Ponsel

![Katalog Ponsel](screenshots/katalog_ponsel.png)

#### 2. Tampilan Halaman Detail pada Ponsel

![Detail Ponsel](screenshots/detail_ponsel.png)

#### 3. Tampilan Halaman Katalog pada Tablet

![Katalog Tablet](screenshots/katalog_tablet.png)

#### 4. Tampilan Halaman Detail pada Tablet

![Detail Tablet](screenshots/detail_tablet.png)

---

### D. Penjelasan Keputusan Desain Responsif

Pengembangan aplikasi Jelajah Sumut menggunakan pendekatan responsif agar tampilan dapat menyesuaikan ukuran layar perangkat. Pada halaman katalog, LayoutBuilder digunakan untuk membaca lebar area yang tersedia dan menentukan jumlah kolom grid. Layar dengan lebar di bawah 600 dp menggunakan dua kolom, lebar 600 hingga di bawah 900 dp menggunakan tiga kolom, sedangkan layar mulai 900 dp menggunakan empat kolom. 

Pada halaman detail, LayoutBuilder digunakan untuk mengatur susunan informasi. Lebar di bawah 700 dp menggunakan susunan vertikal, sementara layar mulai 700 dp menggunakan susunan horizontal agar gambar dan informasi dapat ditampilkan berdampingan. Sementara itu, MediaQuery.sizeOf digunakan pada kerangka navigasi untuk menentukan jenis navigasi berdasarkan ukuran layar. NavigationBar digunakan ketika lebar layar di bawah 840 dp, sedangkan NavigationRail digunakan mulai 840 dp. Expanded, Flexible, dan pembatasan teks juga membantu menjaga komponen tetap berada dalam ruang yang tersedia. Pendekatan ini dipilih karena LayoutBuilder lebih sesuai untuk menentukan tata letak berdasarkan batas ruang suatu komponen, sedangkan MediaQuery digunakan untuk membaca ukuran keseluruhan layar perangkat.

---

### E. Teknologi dan Komponen yang Digunakan

| Komponen | Penerapan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| Material Design 3 | Sistem desain antarmuka |
| GoRouter | Navigasi antarhalaman |
| MediaQuery | Membaca ukuran layar |
| LayoutBuilder | Mengatur layout responsif |
| GridView | Menampilkan daftar destinasi |
| Row dan Column | Mengatur susunan komponen |
| Stack dan Positioned | Menampilkan label di atas gambar |
| Expanded | Mengatur pembagian ruang |
| NavigationBar | Navigasi layar sempit |
| NavigationRail | Navigasi layar lebar |

---

### F. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, AI digunakan sebagai alat bantu untuk memahami instruksi praktikum dan memeriksa dan memperbaiki kesalahan program. Program tetap diuji secara langsung menggunakan Visual Studio Code melalui Flutter Analyze, Flutter Test, dan pengujian tampilan aplikasi pada browser.

---

**Tugas Rutin 6 – Pemrograman Mobile**  
**Universitas Negeri Medan**