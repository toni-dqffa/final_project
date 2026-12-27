# DAFTAR TAUTAN PROYEK UAS MOBILE PROGRAMMING
**Mata Kuliah**: Praktikum Mobile Programming  

---

### IDENTITAS TIM & MAHASISWA
- **Judul Aplikasi**: Kopi Nusantara - Aplikasi Pemesanan Kopi & Camilan Indonesia
- **Anggota Tim**:
  1. **Toni Abiyu Daffa** (NIM: 240605110163) — **Ketua Tim / Lead Developer**
  2. **Mochammad Rafie Rasydan Al Rifqi** — **UI/UX Designer & Co-Developer**
- **Kelas**: Mobile Programming Praktikum E  

---

### DAFTAR TAUTAN PENTING PROYEK UAS (DELIVERABLES)

| Komponen | Tautan / Lokasi Berkas |
| :--- | :--- |
| **1. Repositori Kode GitHub (Publik)** | [https://github.com/toni-dqffa/final_project](https://github.com/toni-dqffa/final_project) |
| **2. Tautan Video Demo UAS (Toni Abiyu Daffa)** | [https://drive.google.com/file/d/1eJibJQnjzw3EG9fb7twyV2XcD4su873r/view?usp=drive_link](https://drive.google.com/file/d/1eJibJQnjzw3EG9fb7twyV2XcD4su873r/view?usp=drive_link) |
| **3. Tautan Folder Daring Google Drive** | [https://drive.google.com/file/d/1T5y6R1lbG_NQFad1nzVU-2ExE5xZ6pe0/view?usp=sharing](https://drive.google.com/file/d/1T5y6R1lbG_NQFad1nzVU-2ExE5xZ6pe0/view?usp=sharing) |
| **4. Berkas Laporan Utama UAS (PDF)** | `LAPORAN_UAS.md` di folder utama proyek |

---

### PEMBAGIAN PERAN DAN KONTRIBUSI ANGGOTA TIM

1. **Toni Abiyu Daffa (NIM: 240605110163)**:
   - **Peran**: Ketua Tim / Lead Developer.
   - **Kontribusi**: Mengembangkan arsitektur state management (`CartService`, `FavoriteService`, `OrderHistoryService`, `ReviewService`), alur transaksi checkout, modal QRIS, pencetakan Struk Thermal (`ReceiptDialog`), pengujian unit test (`flutter test` 100% PASS), dan perekaman video demo UAS mandiri.

2. **Mochammad Rafie Rasydan Al Rifqi**:
   - **Peran**: UI/UX Designer & Co-Developer.
   - **Kontribusi**: Merancang skema warna Material 3 Deep Forest Green, tata letak halaman beranda (`HomePage`), jelajah (`ListPage`), detail produk (`DetailPage`), dan lokasi kedai kopi (`LocationPage`).

---

### PETUNJUK INSTALASI DAN CARA MENJALANKAN APLIKASI

1. **Clone Repositori**:
   ```bash
   git clone https://github.com/toni-dqffa/final_project.git
   cd final_project
   ```

2. **Jalankan Aplikasi di Google Chrome (Web)**:
   ```bash
   flutter run -d chrome
   ```

3. **Jalankan Aplikasi di Android Emulator**:
   ```bash
   flutter emulators --launch Pixel_5
   flutter run
   ```

---

### HASIL PENGUJIAN AKHIR (TESTING RESULT)
- **Static Analysis (`flutter analyze`)**: 0 error.
- **Unit & Widget Test (`flutter test`)**: **100% PASS (All tests passed!)**.
