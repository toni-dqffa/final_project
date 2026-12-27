# LAPORAN CHECKPOINT 4B - BAGIAN PROYEK, KENDALA, DAN SOLUSI
**Mata Kuliah**: Praktikum Mobile Programming  

---

### IDENTITAS MAHASISWA
- **Nama**: Toni Abiyu Daffa  
- **NIM**: 240605110163  
- **Kelas**: Mobile Programming Praktikum E  
- **Judul Proyek**: Kopi Nusantara - Aplikasi Pemesanan Kopi & Camilan Indonesia  

---

### 1. BAGIAN PROYEK YANG DIKERJAKAN
Sebagai pengembang mandiri proyek ini, saya bertanggung jawab penuh mengerjakan seluruh modul aplikasi:
1. **Pembangunan Arsitektur & State Management**: Mengembangkan `CartService`, `FavoriteService`, `OrderHistoryService`, dan `ReviewService` menggunakan `ValueNotifier`.
2. **Pengembangan Antarmuka (UI/UX)**: Membuat Halaman Beranda (`HomePage`), Halaman Jelajah (`ListPage`), Detail Produk (`DetailPage`), Keranjang Belanja (`CartPage`), dan Struk Nota Thermal (`ReceiptDialog`).
3. **Pengolahan Data Asset JSON**: Membuat repositori `CoffeeRepository` dan `SnackRepository` untuk membaca file JSON lokal.

---

### 2. KENDALA UTAMA DAN SOLUSI PENANGANAN

#### Kendala 1: Gambar Jaringan Tidak Muncul / Error saat Offline
- **Deskripsi Masalah**: Gambar dari Unsplash kadang tidak dapat dimuat atau mengalami status HTTP 404 pada beberapa link lama.
- **Solusi**: Mengembangkan widget khusus `AppImage` dengan indikator *loading* serta *errorBuilder* yang menampilkan banner visual ber-gradien warna khas produk lengkap dengan ikon dan label nama menu.

#### Kendala 2: Pengisian Nomor Meja & Tipe Pesanan pada Checkout
- **Deskripsi Masalah**: Pengguna membutuhkan pemisahan antara pesanan *Dine In* dan *Takeaway*.
- **Solusi**: Menambahkan `ChoiceChip` interaktif pada `CartPage` untuk memilih *Dine In* (dengan kolom input Nomor Meja) atau *Takeaway*, lalu menyertakannya pada pencetakan Struk Nota Thermal.

---

### 3. BUKTI HASIL UJI (TESTING RESULT)
Pengujian otomatis menggunakan `flutter test` menunjukkan hasil **100% PASS**:
```text
00:13 +1: Kopi Nusantara smoke test
00:13 +1: All tests passed!
```
