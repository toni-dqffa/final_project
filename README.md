# ☕ Kopi Nusantara - Aplikasi Pemesanan Kopi & Camilan Indonesia

Aplikasi katalog dan pemesanan kopi serta camilan khas Indonesia berbasis **Flutter Material 3** dengan tampilan modern bertema *Deep Forest Green* (`#0B3B2C`). Dibuat untuk memenuhi tugas **Ujian Tengah Semester (UTS) Mobile Programming**.

---

## 👤 Identitas Pembuat

- **Nama**: Toni Abiyu Daffa
- **NIM**: 240605110163
- **Kelas**: Mobile Programming Praktikum E
- **Program Studi**: Teknik Informatika / Ilmu Komputer

---

## ✨ Fitur-Fitur Utama

1. ☕ **Katalog Kopi & Camilan Nusantara**:
   - Menampilkan koleksi biji kopi pilihan (Gayo Aceh, Toraja Sapan, Kintamani Bali, Lampung Robusta, Temanggung Robusta, Dampit Robusta, House Blend Pagi, Espresso Blend Sore) dan camilan tradisional pendamping.
   - Informasi lengkap: Asal daerah, tingkat sangrai (*roast level*), catatan rasa (*flavor notes*), rekomendasi cara seduh, dan deskripsi.

2. ⚡ **Pesan Cepat (Instant Order)**:
   - Fitur pemesanan langsung dari kartu beranda untuk mempercepat proses pesanan kopi andalan.

3. 🔥 **Paket Hemat & Promo Diskon**:
   - Kartu paket promo bundling (*Paket Single Hemat, Paket Berdua Mabar, Paket Ngopi Senja*) dilengkapi badge diskon merah, harga asli dicoret, dan modal rincian isi paket.

4. 🛒 **Keranjang Belanja & Kustomisasi**:
   - Tambah/hapus item pesanan, atur jumlah porsi, serta atur kustomisasi suhu (*Es / Panas*) dan level gula (*Normal / Sedikit / Tanpa Gula*).

5. 🍽️ **Tipe Pesanan & Nomor Meja**:
   - Pilihan tipe pesanan **Makan di Tempat (Dine In)** dengan input **Nomor Meja**, atau **Dibawa Pulang (Takeaway)**.

6. 💳 **Opsi Pembayaran Interaktif**:
   - Pilihan metode bayar via **QRIS** (dilengkapi modal scan kode QR barcode interaktif), **Tunai / Cash**, dan **Transfer Bank**.

7. 🧾 **Struk Pembayaran Nota Thermal**:
   - Pencetakan nota kasir digital dengan tampilan kertas thermal yang realistis. Mengisi ID transaksi, tanggal/jam, nama pemesan, tipe pesanan, nomor meja, rincian produk, PPn 10%, metode bayar, dan barcode.

8. 📜 **Riwayat Pesanan & 1-Click "Pesan Lagi"**:
   - Menyimpan seluruh transaksi yang berhasil diselesaikan, membuka kembali struk pembayaran kapan saja, dan fitur 1-klik untuk memasukkan ulang pesanan ke keranjang.

9. ❤️ **Menu Favorit Saya**:
   - Menandai produk favorit dengan ikon hati (❤️) dan melihat daftar tersimpan di tab khusus **Favorit**.

10. ⭐ **Seksi Ulasan Pembeli**:
    - Melihat ulasan pembeli spesifik untuk setiap produk dan fitur untuk menulis ulasan baru secara *real-time*.

11. 📍 **Daftar Lokasi Kedai Kopi**:
    - Menampilkan daftar cabang resmi Kopi Nusantara (*Malioboro Yogyakarta, Senopati Jakarta, Dago Bandung, Gubeng Surabaya*) beserta alamat, jam operasional, nomor telepon, dan tombol integrasi Google Maps.

---

## 📂 Struktur Proyek

```text
lib/
├── main.dart                  # Entry point & kerangka utama RootPage (NavigationBar)
├── models/
│   ├── coffee.dart            # Data model Kopi & parser JSON
│   ├── snack.dart             # Data model Camilan & parser JSON
│   └── package_deal.dart      # Data model Paket Promo & Diskon
├── pages/
│   ├── home_page.dart         # Beranda utama (Header, Search, Instant Order, Promo, Popular)
│   ├── list_page.dart         # Halaman pencarian & filter tab (Kopi / Camilan)
│   ├── detail_page.dart       # Detail kopi, kustomisasi order, & ulasan pembeli
│   ├── snack_detail_page.dart # Detail camilan, kustomisasi order, & ulasan pembeli
│   ├── cart_page.dart         # Keranjang belanja, Dine In/Takeaway, No. Meja, & Metode Bayar
│   ├── receipt_page.dart      # Dialog Struk Pembayaran Nota Thermal
│   ├── order_history_page.dart# Halaman Riwayat Pesanan & fitur Pesan Lagi
│   ├── favorites_page.dart    # Halaman Menu Favorit Saya
│   ├── location_page.dart     # Halaman Daftar Lokasi Cabang Kedai
│   └── about_page.dart        # Halaman Tentang Aplikasi & Identitas Pembuat
├── services/
│   ├── coffee_repository.dart # Memuat data biji kopi dari JSON
│   ├── snack_repository.dart  # Memuat data camilan dari JSON
│   ├── cart_service.dart      # State management keranjang belanja
│   ├── favorite_service.dart  # State management menu favorit
│   ├── order_history_service.dart # State management riwayat pesanan
│   └── review_service.dart    # State management ulasan pembeli
└── widgets/
    ├── app_image.dart         # Pemuat gambar universal dengan fallback visual
    ├── coffee_tile.dart       # Komponen kartu item kopi
    └── snack_tile.dart        # Komponen kartu item camilan
```

---

## 🛠️ Persyaratan & Cara Menjalankan Aplikasi

### Persyaratan Sistem:
- **Flutter SDK**: 3.x ke atas
- **Dart SDK**: 3.x ke atas
- **Android Studio** / VS Code dengan Flutter Plugin

### Langkah-Langkah Menjalankan:

1. **Clone / Buka Proyek**:
   Buka folder proyek ini di Android Studio atau VS Code.

2. **Ambil Dependensi**:
   Jalankan perintah berikut di terminal:
   ```bash
   flutter pub get
   ```

3. **Jalankan Aplikasi**:
   - **Di Android Emulator (misal Pixel 5)**:
     ```bash
     flutter emulators --launch Pixel_5
     flutter run
     ```
   - **Di Browser Google Chrome (Web)**:
     ```bash
     flutter run -d chrome
     ```
   - **Di Windows Desktop**:
     ```bash
     flutter run -d windows
     ```

---

## 🧪 Pengujian (Testing)

Proyek ini telah melalui pengujian penuh dan bebas dari error static analysis maupun unit test.

- **Menjalankan Linter / Static Analysis**:
  ```bash
  flutter analyze
  ```
- **Menjalankan Test Suite**:
  ```bash
  flutter test
  ```
*(Hasil: **100% PASS - All tests passed!**)*
