# LAPORAN CHECKPOINT 1 - RANGKUMAN PROGRES BELAJAR UNIT 1-2
**Mata Kuliah**: Praktikum Mobile Programming  

---

### IDENTITAS MAHASISWA
- **Nama**: Toni Abiyu Daffa  
- **NIM**: 240605110163  
- **Kelas**: Mobile Programming Praktikum E  

---

### 1. RINGKASAN MATERI BELAJAR (UNIT 1 & UNIT 2)

#### Unit 1: Dasar Tata Letak UI & Konsep Komponen
- Mempelajari pembuatan antarmuka deklaratif (Layout, Text, Image, Column, Row, Container, Card).
- Memahami konsep dasar variabel, fungsi, serta struktur kontrol pada pemrosesan logika antarmuka.

#### Unit 2: Interaktivitas & State Management
- Mempelajari pengaturan state reaktif (`StatefulWidget`, `ValueNotifier`, `ValueListenableBuilder`).
- Mempelajari penanganan event klik tombol (*onPressed*, *onTap*), input teks form, dan dialog modal.

---

### 2. CONTOH POTONGAN KODE & PENJELASAN

Berikut adalah potongan kode pengaturan state reaktif keranjang dan penanganan event pada proyek:

```dart
// Menggunakan ValueNotifier untuk mengelola state keranjang belanja
class CartService {
  static final ValueNotifier<List<CartItem>> itemsNotifier = ValueNotifier([]);

  static void add({required String name, required int price, required int quantity}) {
    final current = List<CartItem>.from(itemsNotifier.value);
    current.add(CartItem(name: name, price: price, quantity: quantity));
    itemsNotifier.value = current;
  }
}
```

**Penjelasan Kode**:  
Kode di atas memanfaatkan `ValueNotifier` untuk menyimpan daftar item keranjang. Saat fungsi `add()` dipanggil, daftar baru dibentuk dan memicu pembaruan antarmuka secara otomatis tanpa me-rebuild seluruh layar.

---

### 3. BUKTI TANGKAPAN LAYAR LATIHAN / CODELAB
*(Tangkapan layar antarmuka aplikasi Kopi Nusantara berbasis Material 3 dengan tema Deep Forest Green)*
