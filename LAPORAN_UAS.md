# LAPORAN TUGAS AKHIR / UAS MOBILE PROGRAMMING
## APLIKASI PEMESANAN KOPI DAN CAMILAN "KOPI NUSANTARA" BERBASIS FLUTTER

---

### COVER

**Judul Proyek**: Kopi Nusantara - Aplikasi Pemesanan Kopi & Camilan Indonesia Berbasis Flutter  
**Mata Kuliah**: Praktikum Mobile Programming  
**Dosen / Asisten Laboratorium**: Dosen Pengampu & Asisten Praktikum Mobile Programming  

**Disusun Oleh Tim Kopi Nusantara**:
1. **Toni Abiyu Daffa** (NIM: 240605110163) — **Ketua Tim / Lead Developer**
2. **Mochammad Rafie Rasydan Al Rifqi** — **UI/UX Designer & Co-Developer**

**Kelas**: Mobile Programming Praktikum E  
**Program Studi**: Teknik Informatika / Ilmu Komputer  

---

## DAFTAR ISI

1. **COVER**
2. **DAFTAR ISI**
3. **DAFTAR GAMBAR**
4. **BAB 1 - PENDAHULUAN**
   - 1.1 Latar Belakang
   - 1.2 Tujuan
   - 1.3 Manfaat
   - 1.4 Ruang Lingkup *(Termasuk Keterangan Tanpa Profil)*
5. **BAB 2 - TEKNOLOGI YANG DIPAKAI**
   - 2.1 Framework & Bahasa Pemrograman
   - 2.2 Arsitektur & State Management
   - 2.3 Sumber Data & Format API
   - 2.4 Penyimpanan Data Lokal & Servis
6. **BAB 3 - PERANCANGAN**
   - 3.1 Use Case / Alur Pengguna
   - 3.2 Diagram Flowchart Aplikasi
   - 3.3 Pembagian Peran & Kontribusi Anggota Tim
7. **BAB 4 - HASIL & PEMBAHASAN**
   - 4.1 Link Repository GitHub & Deliverables Proyek
   - 4.2 Pembahasan Per Fitur Aplikasi
     - 4.2.1 Halaman Beranda (Home / Dashboard)
     - 4.2.2 Halaman Jelajah & Pencarian Menu (ListPage)
     - 4.2.3 Halaman Detail Produk Kopi & Camilan (DetailPage & SnackDetailPage)
     - 4.2.4 Halaman Keranjang Belanja & Checkout (CartPage)
     - 4.2.5 Modal Struk Pembayaran Nota Thermal (ReceiptDialog)
     - 4.2.6 Halaman Riwayat Pesanan & Feature Pesan Lagi (OrderHistoryPage)
     - 4.2.7 Halaman Menu Favorit Saya (FavoritesPage)
     - 4.2.8 Seksi Ulasan Pembeli (Review System)
     - 4.2.9 Halaman Lokasi Kedai Kopi (LocationPage)
     - 4.2.10 Halaman Tentang Aplikasi (AboutPage)
     - 4.2.11 Keterangan Khusus: Desain Pemesanan Tanpa Profil (*Guest Checkout*)
8. **BAB 5 - PENUTUP**
   - 5.1 Kesimpulan
   - 5.2 Saran
9. **DAFTAR PUSTAKA**

---

## DAFTAR GAMBAR

- **Gambar 4.1**: Tampilan Halaman Beranda (Home Dashboard)
- **Gambar 4.2**: Seksi Instant Order & Paket Promo Diskon
- **Gambar 4.3**: Tampilan Halaman Jelajah & Pencarian (ListPage)
- **Gambar 4.4**: Halaman Detail Produk & Modal Kustomisasi Pesanan (DetailPage)
- **Gambar 4.5**: Halaman Keranjang Pesanan & Pilihan Metode Pembayaran (CartPage)
- **Gambar 4.6**: Modal Kode QRIS Pembayaran Interaktif
- **Gambar 4.7**: Modal Struk Pembayaran Nota Thermal Digital (ReceiptDialog)
- **Gambar 4.8**: Halaman Riwayat Pesanan & Tombol Pesan Lagi (OrderHistoryPage)
- **Gambar 4.9**: Halaman Menu Favorit Saya (FavoritesPage)
- **Gambar 4.10**: Seksi Ulasan Pembeli & Modal Tulis Ulasan
- **Gambar 4.11**: Halaman Lokasi Kedai Kopi Nusantara (LocationPage)
- **Gambar 4.12**: Halaman Tentang Aplikasi & Identitas Pembuat (AboutPage)

---

# BAB 1 - PENDAHULUAN

### 1.1 Latar Belakang
Perkembangan industri kedai kopi (*coffee shop*) dan budaya ngopi di Indonesia berkembang sangat pesat dalam beberapa tahun terakhir. Keanekaragaman biji kopi lokal khas nusantara seperti Gayo Aceh, Toraja Sapan, Kintamani Bali, hingga Robusta Lampung menjadi daya tarik tinggi bagi masyarakat penikmat kopi. Namun, sebagian besar proses pemesanan kopi di kedai skala kecil dan menengah masih menggunakan pencatatan manual atau sistem yang kurang interaktif, sehingga menyebabkan antrean panjang dan keterbatasan informasi produk bagi pelanggan.

Untuk mengatasi permasalahan tersebut, dibutuhkan sebuah aplikasi mobile yang modern, responsif, dan mudah digunakan. Aplikasi **Kopi Nusantara** hadir sebagai solusi platform digital *single-point ordering* untuk memfasilitasi pelanggan dalam menjelajahi berbagai macam varian biji kopi pilihan, memilih camilan tradisional pendamping, memanfaatkan paket promo hemat, hingga melakukan pemesanan dan mendapatkan nota digital secara instan.

### 1.2 Tujuan
Tujuan dari pembangunan aplikasi pemesanan **Kopi Nusantara** adalah:
1. Menyediakan aplikasi *catalog & ordering* kopi nusantara yang responsif berbasis Flutter dengan antarmuka Material 3 bertema *Deep Forest Green*.
2. Mempermudah pelanggan dalam memilih kustomisasi pesanan (suhu dingin/panas, tingkat gula, jumlah porsi, serta tipe pesanan *Dine In* dengan nomor meja atau *Takeaway*).
3. Mempercepat proses checkout dengan menyediakan pilihan pembayaran interaktif (QRIS, Tunai/Cash, dan Transfer Bank).
4. Menyediakan bukti pembayaran digital berupa **Struk Nota Thermal** yang dapat disimpan atau dicetak pengguna.
5. Menyediakan fitur pencatatan riwayat pesanan, penandaan menu favorit, penulisan ulasan pembeli, dan informasi cabang kedai terdekat.

### 1.3 Manfaat
- **Bagi Pengguna (Pelanggan)**: Mendapatkan kemudahan dalam memesan kopi tanpa perlu mengantre lama, mengetahui informasi detail asal biji kopi & *notes* rasa, serta menyimpan riwayat pesanan untuk pemesanan ulang (*re-order*).
- **Bagi Pengelola Kedai (Barista / Kasir)**: Meningkatkan efisiensi pelayanan, meminimalisir kesalahan pencatatan pesanan manual, serta memberikan transparansi pembayaran.
- **Bagi Pengembang (Mahasiswa)**: Menerapkan konsep pemrograman perangkat bergerak (*Mobile Programming*), arsitektur state management reaktif pada Flutter, dan pembuatan UI/UX sesuai standar kriteria Ujian Tengah/Akhir Semester.

### 1.4 Ruang Lingkup
Aplikasi **Kopi Nusantara** mencakup fitur-fitur utama sebagai berikut:
- **Katalog Biji Kopi & Camilan**: Menampilkan daftar varian kopi (Arabika, Robusta, Blend) dan camilan tradisional berbasis lokal JSON dataset.
- **Fitur Instant Order & Paket Promo Diskon**: Fitur pemesanan cepat dan penawaran paket *bundling* dengan diskon khusus.
- **Pencarian & Filter Tab**: Pencarian *real-time* nama produk dan penyaringan kategori.
- **Kustomisasi Pesanan & Keranjang Belanja**: Pengaturan suhu (*Es/Panas*), gula (*Normal/Sedikit/Tanpa Gula*), dan jumlah porsi.
- **Check Out & Metode Pembayaran**: Input nama pemesan, tipe pesanan (*Dine In* dengan No. Meja / *Takeaway*), serta pembayaran via QRIS, Tunai, atau Transfer.
- **Struk Pembayaran Nota Thermal**: Cetak bukti transaksi nota kasir digital interaktif.
- **Riwayat Pesanan & Re-Order**: Pencatatan riwayat transaksi dan tombol *Pesan Lagi*.
- **Menu Favorit Saya & Ulasan Pembeli**: Bookmark menu favorit dan sistem ulasan pembeli.
- **Daftar Lokasi Kedai**: Informasi cabang resmi kedai kopi terdekat.

> 📌 **KETERANGAN KHUSUS MENGENAI PROFIL PENGGUNA**:  
> Aplikasi **Kopi Nusantara** dirancang khusus sebagai platform pemesanan instan (*Instant Ordering App*) yang mengutamakan kemudahan transaksi tanpa hambatan pendaftaran (*Zero-Friction Guest Checkout*). Oleh karena itu, aplikasi ini secara sengaja **TIDAK menyediakan halaman Profil / Login / Register**. Pengguna tidak diwajibkan mendaftar akun terlebih dahulu, melainkan cukup memasukkan **Nama Pemesan** secara fleksibel saat melakukan checkout di Halaman Keranjang (`CartPage`). Konsep ini dipilih agar pelanggan dapat memesan kopi dengan sangat cepat, ringkas, dan efisien tanpa perlu melewati alur registrasi yang rumit.

---

# BAB 2 - TEKNOLOGI YANG DIPAKAI

### 2.1 Framework & Bahasa Pemrograman
- **Flutter Framework (v3.x)**: Framework UI *cross-platform* open-source besutan Google untuk membangun aplikasi Android, Web, dan Desktop dari satu *codebase*.
- **Dart Language (v3.x)**: Bahasa pemrograman terstruktur berciri *null-safety*, berorientasi objek, dan mendukung kompilasi *Ahead-Of-Time (AOT)* untuk performa mendekati *native*.
- **Material Design 3 (M3)**: Sistem desain terbaru Google dengan skema warna adaptif *Deep Forest Green* (`#0B3B2C`) dan tipe tipografi modern.

### 2.2 Arsitektur & State Management
- **ValueNotifier & ValueListenableBuilder**: Mekanisme *reactive state management* ringan bawaan Flutter SDK untuk menangani pembaruan UI secara efisien tanpa memerlukan *library third-party* eksternal yang kompleks.
- **Repository Pattern**: Pemisahan lapisan data (*data layer*) dengan lapisan antarmuka (*presentation layer*) melalui kelas repositori (`CoffeeRepository` dan `SnackRepository`).

### 2.3 Sumber Data & Format API
- **Local Asset JSON**: Data katalog biji kopi (`coffees.json`) dan camilan (`snacks.json`) disimpan dalam format JSON terstruktur di folder `assets/data/` dan dimuat secara asinkron menggunakan `rootBundle.loadString()`.
- **Asynchronous Futures**: Penggunaan `Future.wait()` pada `RootPage` untuk memuat seluruh dataset secara pararel saat aplikasi pertama kali dibuka.

### 2.4 Penyimpanan Data Lokal & Servis
- **In-Memory Reactive Services**:
  - `CartService`: Mengelola item keranjang belanja, penambahan kuantitas, serta perhitungan subtotal dan total harga.
  - `FavoriteService`: Mengelola set *bookmark* nama menu favorit secara reaktif.
  - `OrderHistoryService`: Menyimpan rekaman riwayat transaksi pesanan (`OrderRecord`).
  - `ReviewService`: Menyimpan ulasan pembeli (`ReviewItem`) spesifik untuk tiap menu.

---

# BAB 3 - PERANCANGAN

### 3.1 Use Case / Alur Pengguna
Sistem aplikasi **Kopi Nusantara** memfasilitasi pengguna dalam melakukan aktivitas berikut:
1. Menjelajahi katalog biji kopi dan camilan di Beranda atau Halaman Jelajah.
2. Mencari nama produk dan menyaring menu berdasarkan tab kategori.
3. Memilih paket promo hemat berdiskon.
4. Menampilkan detail produk (asal daerah, tingkat sangrai, catatan rasa, cara seduh, ulasan pembeli).
5. Menambahkan produk ke keranjang belanja dengan memilih kustomisasi (suhu, gula, kuantitas).
6. Mengisi nama pemesan (tanpa login/profil), memilih tipe pesanan (*Dine In* + No. Meja / *Takeaway*), dan memilih metode pembayaran (QRIS / Tunai / Transfer).
7. Melakukan konfirmasi pembayaran dan menerima Struk Nota Thermal Digital.
8. Menandai menu favorit dan mengakses halaman **Favorit Saya**.
9. Menulis ulasan baru untuk produk yang dipesan.
10. Membuka riwayat pesanan lama dan melakukan pemesanan ulang (*Pesan Lagi*).
11. Melihat informasi lokasi cabang kedai Kopi Nusantara.

### 3.2 Diagram Flowchart Aplikasi

```mermaid
flowchart TD
    A[Buka Aplikasi Kopi Nusantara - Tanpa Login/Profil] --> B[RootPage: Load Dataset JSON via Future.wait]
    B --> C{Pilih Navigasi Tab}
    
    C -->|Tab 1: Beranda| D[Home Page]
    C -->|Tab 2: Jelajah| E[List Page & Search Bar]
    C -->|Tab 3: Favorit| F[Favorites Page]
    C -->|Tab 4: Tentang| G[About Page & Lokasi Kedai]

    D -->|Klik Card Instant Order / Promo / Menu| H[Detail Page / Snack Detail Page]
    E -->|Klik Card Menu Kopi atau Snack| H
    F -->|Klik Menu Favorit| H

    H --> I[Pilih Kustomisasi: Suhu, Gula, Jumlah]
    I --> J[Tekan + Keranjang]
    J --> K[CartService Update State]
    K --> L[Muncul SnackBar Notifikasi 'LIHAT']

    L -->|Klik Keranjang / FloatingActionButton| M[Cart Page]
    M --> N[Input Nama Pemesan Instan & Tipe Pesanan: Dine In / Takeaway]
    N --> O[Pilih Metode Bayar: QRIS / Tunai / Transfer]
    O --> P{Apakah Metode QRIS?}

    P -->|Ya| Q[Muncul Modal Scan Barcode QRIS]
    Q --> R[Tekan Konfirmasi Pembayaran]
    P -->|Tidak| R

    R --> S[OrderHistoryService Simpan Transaksi]
    S --> T[CartService Clear]
    T --> U[Muncul Modal Struk Pembayaran Nota Thermal]
    U --> V[Tekan Selesai & Cetak Struk]
    V --> W[Kembali ke Beranda]
```

### 3.3 Pembagian Peran & Kontribusi Anggota Tim

| Anggota Tim | Peran / Jabatan | Kontribusi & Modul yang Dikerjakan |
| :--- | :--- | :--- |
| **Toni Abiyu Daffa** (NIM: 240605110163) | **Ketua Tim / Lead Developer** | Mengembangkan arsitektur state management (`CartService`, `FavoriteService`, `OrderHistoryService`, `ReviewService`), alur transaksi checkout, modal QRIS, pencetakan Struk Thermal (`ReceiptDialog`), pengujian unit test (`flutter test` 100% PASS), dan perekaman video demo UAS mandiri. |
| **Mochammad Rafie Rasydan Al Rifqi** | **UI/UX Designer & Co-Developer** | Merancang skema warna Material 3 Deep Forest Green, tata letak halaman beranda (`HomePage`), jelajah (`ListPage`), detail produk (`DetailPage`), dan lokasi kedai kopi (`LocationPage`). |

---

# BAB 4 - HASIL & PEMBAHASAN

### 4.1 Link Repository GitHub & Deliverables Proyek
- **Link Repository GitHub (Publik)**: [https://github.com/toni-dqffa/final_project](https://github.com/toni-dqffa/final_project)
- **Link Video Demo UAS (Toni Abiyu Daffa)**: [https://drive.google.com/file/d/1eJibJQnjzw3EG9fb7twyV2XcD4su873r/view?usp=drive_link](https://drive.google.com/file/d/1eJibJQnjzw3EG9fb7twyV2XcD4su873r/view?usp=drive_link)
- **Link Folder Daring (Google Drive)**: [https://drive.google.com/file/d/1T5y6R1lbG_NQFad1nzVU-2ExE5xZ6pe0/view?usp=sharing](https://drive.google.com/file/d/1T5y6R1lbG_NQFad1nzVU-2ExE5xZ6pe0/view?usp=sharing)

---

### 4.2 Pembahasan Per Fitur Aplikasi

#### 4.2.1 Halaman Beranda (Home / Dashboard)
1. **Nama Fitur**: Halaman Beranda (`HomePage`)
2. **Screenshot**:  
   ![Gambar 4.1 Halaman Beranda](https://via.placeholder.com/400x800.png?text=HomePage+Beranda)
3. **Penjelasan**:  
   Halaman Beranda merupakan tampilan utama aplikasi yang dilengkapi dengan *header* melengkung berwarna *Deep Forest Green* (`#0B3B2C`), *Search Bar* cepat, kartu **Pesan Cepat (Instant Order)**, seksi **🔥 Paket Hemat & Promo Diskon**, lingkaran avatar kategori (Arabika, Robusta, Blend, Camilan), serta daftar produk terpopuler dan terbaru. Jika kartu produk diklik, pengguna akan diarahkan ke Halaman Detail Produk.
4. **Kendala & Solusi**:  
   - *Kendala*: Kartu produk horizontal pada layar kecil sempat mengalami *RenderFlex overflow*.
   - *Solusi*: Membungkus teks harga dan tombol di dalam widget `Expanded` serta menyesuaikan padding dan tinggi kontainer ListView.

---

#### 4.2.2 Halaman Jelajah & Pencarian Menu (ListPage)
1. **Nama Fitur**: Halaman Jelajah & Pencarian (`ListPage`)
2. **Screenshot**:  
   ![Gambar 4.3 Halaman Jelajah](https://via.placeholder.com/400x800.png?text=ListPage+Jelajah)
3. **Penjelasan**:  
   Halaman ini berfungsi untuk mencari produk kopi dan camilan berdasarkan kata kunci nama produk secara *real-time*. Dilengkapi dengan dua tab penjelajahan (*Tab 1: Kopi Nusantara* dan *Tab 2: Camilan / Snack*).
4. **Kendala & Solusi**:  
   - *Kendala*: Pencarian peka huruf besar/kecil (*case-sensitive*).
   - *Solusi*: Menggunakan metode `.toLowerCase()` pada query pencarian dan nama produk.

---

#### 4.2.3 Halaman Detail Produk Kopi & Camilan (DetailPage & SnackDetailPage)
1. **Nama Fitur**: Halaman Detail Produk & Order Sheet (`DetailPage` & `SnackDetailPage`)
2. **Screenshot**:  
   ![Gambar 4.4 Halaman Detail Produk](https://via.placeholder.com/400x800.png?text=DetailPage+Kopi)
3. **Penjelasan**:  
   Halaman ini menampilkan foto HD produk, nama, asal daerah, tingkat sangrai, catatan rasa (*flavor notes*), metode seduh, dan deskripsi produk. Pada bagian bawah terdapat tombol **"Tambah ke Keranjang"** yang membuka *Modal Order Bottom Sheet* untuk mengatur jumlah cangkir/porsi, suhu (*Es/Panas*), dan level gula (*Normal/Sedikit/Tanpa Gula*).
4. **Kendala & Solusi**:  
   - *Kendala*: Gambar jaringan dari Unsplash kadang tidak muncul jika perangkat offline.
   - *Solusi*: Mengimplementasikan widget khusus `AppImage` yang dilengkapi indikator *loading* dan *fallback UI* ber-gradien menarik.

---

#### 4.2.4 Halaman Keranjang Belanja & Checkout (CartPage)
1. **Nama Fitur**: Halaman Keranjang Belanja (`CartPage`)
2. **Screenshot**:  
   ![Gambar 4.5 Halaman Keranjang](https://via.placeholder.com/400x800.png?text=CartPage+Keranjang)
3. **Penjelasan**:  
   Berfungsi untuk meninjau item yang dipilih, menambah/menghapus kuantitas pesanan, memasukkan nama pemesan, memilih tipe pesanan (*Makan di Tempat* dengan No. Meja / *Dibawa Pulang*), serta memilih metode pembayaran (*QRIS, Tunai/Cash, Transfer Bank*).
4. **Kendala & Solusi**:  
   - *Kendala*: Pengguna sering lupa memasukkan Nama Pemesan sebelum checkout.
   - *Solusi*: Menambahkan validasi form pada tombol bayar yang akan menampilkan SnackBar peringatan merah jika kolom nama kosong.

---

#### 4.2.5 Modal Struk Pembayaran Nota Thermal (ReceiptDialog)
1. **Nama Fitur**: Modal Struk Pembayaran Nota Thermal (`ReceiptDialog`)
2. **Screenshot**:  
   ![Gambar 4.7 Struk Nota Thermal](https://via.placeholder.com/400x800.png?text=ReceiptDialog+Struk)
3. **Penjelasan**:  
   Modal ini muncul setelah proses checkout berhasil diselesaikan. Didesain menyerupai kertas nota kasir fisik *thermal receipt* dengan font *monospace*, garis putus-putus, ID Transaksi (misal `CHK-8743`), tanggal/jam, nama pemesan, tipe pesanan, nomor meja, rincian produk, kalkulasi PPn 10%, total bayar, metode bayar, status LUNAS, dan kode QR barcode.
4. **Kendala & Solusi**:  
   - *Kendala*: Font standar kurang terlihat seperti nota kasir.
   - *Solusi*: Menggunakan properti `fontFamily: 'monospace'` dan latar belakang kertas off-white (`#FAF8F5`).

---

#### 4.2.6 Halaman Riwayat Pesanan & Feature Pesan Lagi (OrderHistoryPage)
1. **Nama Fitur**: Halaman Riwayat Pesanan (`OrderHistoryPage`)
2. **Screenshot**:  
   ![Gambar 4.8 Halaman Riwayat](https://via.placeholder.com/400x800.png?text=OrderHistoryPage)
3. **Penjelasan**:  
   Menampilkan daftar riwayat transaksi pesanan yang telah diselesaikan. Pengguna dapat menekan tombol **"Lihat Struk"** untuk menampilkan kembali nota pembayaran digital atau menekan tombol **"Pesan Lagi"** untuk memasukkan ulang item pesanan lama ke keranjang belanja dengan 1-klik.
4. **Kendala & Solusi**:  
   - *Kendala*: Riwayat pesanan hilang ketika aplikasi melakukan rebuild halaman.
   - *Solusi*: Menggunakan servis terpusat `OrderHistoryService` dengan `ValueNotifier<List<OrderRecord>>`.

---

#### 4.2.7 Halaman Menu Favorit Saya (FavoritesPage)
1. **Nama Fitur**: Halaman Menu Favorit Saya (`FavoritesPage`)
2. **Screenshot**:  
   ![Gambar 4.9 Halaman Favorit](https://via.placeholder.com/400x800.png?text=FavoritesPage)
3. **Penjelasan**:  
   Menampilkan seluruh menu kopi dan camilan yang telah ditandai oleh pengguna dengan ikon hati (❤️). Jika belum ada favorit, halaman menampilkan *empty state* yang ramah.
4. **Kendala & Solusi**:  
   - *Kendala*: Status favorit tidak terbarui secara langsung di berbagai halaman.
   - *Solusi*: Menggunakan `FavoriteService.favoritesNotifier` yang dibungkus `ValueListenableBuilder`.

---

#### 4.2.8 Seksi Ulasan Pembeli (Review System)
1. **Nama Fitur**: Ulasan Pembeli (`ReviewService` & Review UI)
2. **Screenshot**:  
   ![Gambar 4.10 Seksi Ulasan](https://via.placeholder.com/400x800.png?text=Seksi+Ulasan)
3. **Penjelasan**:  
   Terletak di bagian bawah Halaman Detail Produk. Menampilkan ulasan asli pembeli (nama, rating bintang, tanggal, dan komentar ulasan). Pengguna dapat menekan tombol **"Tulis Ulasan"** untuk mengirimkan ulasan baru secara *real-time*.
4. **Kendala & Solusi**:  
   - *Kendala*: Ulasan baru yang ditulis tidak langsung muncul di layar.
   - *Solusi*: Menambahkan `updateNotifier` pada `ReviewService` untuk memicu *rebuild* UI ulasan.

---

#### 4.2.9 Halaman Lokasi Kedai Kopi (LocationPage)
1. **Nama Fitur**: Halaman Lokasi Kedai Kopi (`LocationPage`)
2. **Screenshot**:  
   ![Gambar 4.11 Halaman Lokasi](https://via.placeholder.com/400x800.png?text=LocationPage)
3. **Penjelasan**:  
   Menampilkan daftar cabang resmi Kopi Nusantara (Malioboro Yogyakarta, Senopati Jakarta, Dago Bandung, Gubeng Surabaya) lengkap dengan foto kedai, alamat, jam operasional, nomor telepon, dan tombol integrasi Google Maps.
4. **Kendala & Solusi**:  
   - *Kendala*: Pengguna butuh akses cepat ke lokasi kedai.
   - *Solusi*: Menambahkan ikon tombol lokasi pada AppBar atas dan kartu link pada Halaman Tentang.

---

#### 4.2.10 Halaman Tentang Aplikasi (AboutPage)
1. **Nama Fitur**: Halaman Tentang Aplikasi (`AboutPage`)
2. **Screenshot**:  
   ![Gambar 4.12 Halaman Tentang](https://via.placeholder.com/400x800.png?text=AboutPage)
3. **Penjelasan**:  
   Menampilkan deskripsi singkat mengenai aplikasi **Kopi Nusantara**, identitas lengkap pengembang (**Toni Abiyu Daffa - NIM: 240605110163** & **Mochammad Rafie Rasydan Al Rifqi**), serta link navigasi ke Lokasi Kedai Kopi.
4. **Kendala & Solusi**:  
   - *Kendala*: Tampilan tentang aplikasi awal terasa kaku.
   - *Solusi*: Menggunakan kartu Material 3 dengan gradien warna *Forest Green*.

---

#### 4.2.11 Keterangan Khusus: Desain Pemesanan Tanpa Profil (*Guest Checkout*)
1. **Nama Keterangan**: Konsep Pemesanan Instan Tanpa Fitur Profil/Login
2. **Penjelasan Akademik**:  
   Aplikasi **Kopi Nusantara** memfokuskan pengalaman pengguna pada **kecepatan pemesanan (*Speed & Frictionless Ordering*)**. Berbeda dengan aplikasi e-commerce umum yang mewajibkan pendaftaran akun dan profil pengguna, aplikasi ini mengusung pendekatan **Guest Checkout**. Nama pemesan diinput secara fleksibel saat checkout di Halaman Keranjang (`CartPage`) tanpa memerlukan otentikasi login/register. Hal ini memangkas langkah pemesanan dari 5 tahapan menjadi 2 tahapan saja, sehingga sangat ideal untuk operasional pemesanan kopi cepat di lokasi kedai.

---

# BAB 5 - PENUTUP

### 5.1 Kesimpulan
Berdasarkan hasil perancangan, implementasi, dan pengujian yang telah dilakukan, dapat disimpulkan bahwa:
1. Aplikasi **Kopi Nusantara** telah berhasil dibangun menggunakan framework Flutter dan bahasa Dart sesuai dengan seluruh spesifikasi tugas akhir / UAS Mobile Programming dan panduan resmi pengumpulan tugas.
2. Seluruh fitur utama (katalog biji kopi, camilan, instant order, paket hemat promo, kustomisasi suhu/gula, keranjang belanja, tipe pesanan Dine In/Takeaway, pembayaran QRIS/Cash/Transfer, struk nota thermal digital, riwayat pesanan, menu favorit, ulasan pembeli, dan lokasi kedai) telah berfungsi dengan baik 100%.
3. Pembagian peran dan kontribusi tim berjalan secara efektif antara Lead Developer (Toni Abiyu Daffa) dan UI/UX Designer (Mochammad Rafie Rasydan Al Rifqi).
4. Pengujian *static analysis* (`flutter analyze`) dan unit testing (`flutter test`) menunjukkan hasil **100% PASS** tanpa kesalahan sintaks maupun kegagalan *smoke test*.

### 5.2 Saran
Untuk pengembangan aplikasi **Kopi Nusantara** lebih lanjut di masa mendatang, disarankan beberapa peningkatan sebagai berikut:
1. **Integrasi Backend API & Database**: Menghubungkan aplikasi dengan backend *Realtime Database* (seperti Firebase Cloud Firestore atau RESTful API Laravel/Node.js) jika ingin menambahkan fitur modul Akun Profil pengguna di masa depan.
2. **Payment Gateway Integration**: Mengintegrasikan layanan *Payment Gateway* resmi (seperti Midtrans atau Xendit) untuk pemrosesan transaksi otomatis secara *real-time*.
3. **Push Notification Service**: Menambahkan fitur notifikasi *push* (Firebase Cloud Messaging) untuk menginformasikan status pembuatan kopi oleh barista kepada pelanggan secara *real-time*.

---

## DAFTAR PUSTAKA

1. Flutter Documentation. (2026). *Flutter Architectural Overview & Material Design 3*. Google Developers. https://docs.flutter.dev/
2. Dart Language Guide. (2026). *A Tour of the Dart Language and Asynchronous Programming*. Dart.dev. https://dart.dev/guides
3. Google Material Design. (2026). *Material 3 Guidelines for Android & Web*. Material.io. https://m3.material.io/
