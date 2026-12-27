# LAPORAN CHECKPOINT 4A - UJI FITUR UTAMA KELOMPOK & PERBAIKAN APLIKASI
**Mata Kuliah**: Praktikum Mobile Programming  

---

### IDENTITAS TIM & MAHASISWA
- **Judul Aplikasi**: Kopi Nusantara - Aplikasi Pemesanan Kopi & Camilan Indonesia
- **Anggota Tim**:
  1. **Toni Abiyu Daffa** (NIM: 240605110163) — **Ketua Tim / Lead Developer**
  2. **Mochammad Rafie Rasydan Al Rifqi** — **UI/UX Designer & Co-Developer**
- **Kelas**: Mobile Programming Praktikum E  

---

### 1. HASIL PENGUJIAN FITUR UTAMA (DATA BENAR & DATA SALAH)

| No | Skenario Pengujian | Input Data (Benar / Salah) | Hasil yang Diharapkan | Status Hasil Uji |
| :-: | :--- | :--- | :--- | :-: |
| 1 | **Pencarian Nama Produk** | Data Benar: `"Gayo"` | Menampilkan menu Kopi Gayo Aceh | **BERHASIL (PASS)** |
| 2 | **Pencarian Nama Produk** | Data Salah: `"Xyz123"` | Menampilkan *empty state* "Kopi tidak ditemukan" | **BERHASIL (PASS)** |
| 3 | **Input Nama Pemesan Checkout** | Data Benar: `"Toni"` | Memproses pesanan dan mencetak Struk Nota Thermal | **BERHASIL (PASS)** |
| 4 | **Input Nama Pemesan Checkout** | Data Salah: `""` (Kosong) | Menolak checkout & memicu SnackBar peringatan merah | **BERHASIL (PASS)** |
| 5 | **Pemuatan Gambar Produk** | Jaringan Offline / HTTP Error | Menampilkan banner visual `AppImage` ber-gradien & ikon | **BERHASIL (PASS)** |

---

### 2. PERBAIKAN APLIKASI YANG DILAKUKAN TIM

1. **Perbaikan Validasi Form Checkout**: Menambahkan pengaman pada `CartPage` agar transaksi tidak dapat dilanjutkan jika Nama Pemesan belum diisi.
2. **Perbaikan Pemuatan Gambar (`AppImage`)**: Mengganti URL gambar yang kedaluwarsa dan mengimplementasikan *fallback UI* gradien warna khas produk agar antarmuka tidak pernah tampak kosong/rusak.
3. **Perbaikan Layout Responisif**: Menggunakan widget `Expanded` pada kartu produk horizontal di `HomePage` untuk mencegah *RenderFlex overflow*.

---

### 3. KONTRIBUSI DAN PERAN TIAP ANGGOTA TIM

- **Toni Abiyu Daffa (NIM: 240605110163)** — *Ketua Tim / Lead Developer*:
  - Mengembangkan logika state management (`CartService`, `FavoriteService`, `OrderHistoryService`, `ReviewService`), alur transaksi checkout, modal QRIS, pencetakan Struk Thermal (`ReceiptDialog`), dan otomatisasi unit testing (`flutter test`).

- **Mochammad Rafie Rasydan Al Rifqi** — *UI/UX Designer & Co-Developer*:
  - Merancang skema warna Material 3 Deep Forest Green (`#0B3B2C`), tata letak halaman beranda (`HomePage`), jelajah (`ListPage`), detail produk (`DetailPage`), dan lokasi kedai kopi (`LocationPage`).
