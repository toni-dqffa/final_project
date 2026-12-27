# LAPORAN CHECKPOINT 4B - BAGIAN PROYEK INDIVIDU, KENDALA, DAN SOLUSI
**Mata Kuliah**: Praktikum Mobile Programming  

---

### IDENTITAS MAHASISWA
- **Nama**: Toni Abiyu Daffa  
- **NIM**: 240605110163  
- **Peran dalam Tim**: **Ketua Tim / Lead Developer**  
- **Nama Anggota Tim**: Mochammad Rafie Rasydan Al Rifqi (UI/UX Designer & Co-Developer)  
- **Judul Proyek**: Kopi Nusantara - Aplikasi Pemesanan Kopi & Camilan Indonesia  
- **Kelas**: Mobile Programming Praktikum E  

---

### 1. BAGIAN PROYEK YANG DIKERJAKAN SAYA (TONI ABIYU DAFFA)

Sebagai **Ketua Tim & Lead Developer**, modul dan fitur yang saya kembangkan meliputi:
1. **Arsitektur & State Management**: Mengembangkan servis reaktif `CartService`, `FavoriteService`, `OrderHistoryService`, dan `ReviewService` berbasis `ValueNotifier`.
2. **Alur Transaksi & Checkout**: Mengembangkan halaman `CartPage` dengan pilihan tipe pesanan (*Dine In* + No. Meja / *Takeaway*) dan pilihan pembayaran interaktif (*QRIS, Tunai/Cash, Transfer Bank*).
3. **Cetak Struk Nota Thermal Digital**: Mengembangkan komponen `ReceiptDialog` yang menggambar nota kasir thermal digital lengkap dengan ID Transaksi, PPn 10%, dan QR barcode.
4. **Fitur Riwayat & Re-Order**: Mengembangkan `OrderHistoryPage` dengan fitur 1-klik *Pesan Lagi*.
5. **Otomatisasi Testing**: Menulis dan menjalankan unit test suite (`flutter test` 100% PASS).

---

### 2. KENDALA UTAMA DAN SOLUSI PENANGANAN

#### Kendala 1: Kegagalan Pemuatan Gambar Jaringan (HTTP Error / Offline)
- **Deskripsi Masalah**: Gambar produk dari jaringan Unsplash mengalami error HTTP 404 pada beberapa link lama atau saat kondisi jaringan lambat.
- **Solusi Saya**: Mengembangkan widget mandiri `AppImage` dengan indikator *loading* serta *errorBuilder* yang menampilkan banner visual ber-gradien warna khas produk lengkap dengan ikon dan label nama menu.

#### Kendala 2: Validasi Nama Pemesan & Pengisian Nomor Meja saat Checkout
- **Deskripsi Masalah**: Pelanggan sering lupa mengisi nama pemesan atau nomor meja sebelum konfirmasi pembayaran.
- **Solusi Saya**: Menambahkan validasi form ketat pada `CartPage` yang menolak transaksi dan menampilkan SnackBar peringatan merah jika nama belum diisi.

---

### 3. BUKTI HASIL UJI KODE (TESTING RESULT)
Pengujian otomatis menggunakan `flutter test` menunjukkan hasil **100% PASS**:
```text
00:12 +1: Kopi Nusantara smoke test
00:12 +1: All tests passed!
```
