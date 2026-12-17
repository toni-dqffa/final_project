import 'package:flutter/material.dart';

/// Model ulasan dari pembeli.
class ReviewItem {
  final String userName;
  final double rating;
  final String dateStr;
  final String comment;

  ReviewItem({
    required this.userName,
    required this.rating,
    required this.dateStr,
    required this.comment,
  });
}

/// Layanan manajemen ulasan pembeli spesifik untuk setiap menu kopi & camilan.
class ReviewService {
  static final Map<String, List<ReviewItem>> _reviews = {
    'Gayo Aceh': [
      ReviewItem(
          userName: 'Budi Santoso',
          rating: 5.0,
          dateStr: 'Kemarin',
          comment: 'Rasa kopi gayonya mantap banget! Body tebal dan aromanya karamel banget.'),
      ReviewItem(
          userName: 'Siti Rahma',
          rating: 4.5,
          dateStr: '3 hari yang lalu',
          comment: 'Asamnya pas di lidah, diseduh V60 manisnya makin keluar.'),
      ReviewItem(
          userName: 'Fahri Hamzah',
          rating: 5.0,
          dateStr: 'Seminggu yang lalu',
          comment: 'Aroma rempahnya berasa banget khas dataran tinggi Gayo, cocok buat ngopi pagi!'),
    ],
    'Toraja Sapan': [
      ReviewItem(
          userName: 'Andi Wijaya',
          rating: 5.0,
          dateStr: '2 hari yang lalu',
          comment: 'Aftertaste-nya panjang, wangi kayu manis dan tembakaunya berasa banget.'),
      ReviewItem(
          userName: 'Ratna Sari',
          rating: 4.8,
          dateStr: '4 hari yang lalu',
          comment: 'Kopi khas Sulawesi terbaik! Mantap diseduh pakai French Press.'),
    ],
    'Kintamani Bali': [
      ReviewItem(
          userName: 'Gede Sukarta',
          rating: 4.8,
          dateStr: 'Hari ini',
          comment: 'Cita rasa jeruk dan floralnya segar banget! Sangat unik untuk kopi single origin Bali.'),
      ReviewItem(
          userName: 'Maya Putri',
          rating: 4.6,
          dateStr: '3 hari yang lalu',
          comment: 'Kopi light roast yang ringan, harum manis madu, cocok buat yang suka kopi asam segar.'),
    ],
    'Lampung Robusta': [
      ReviewItem(
          userName: 'Hendra Gunawan',
          rating: 4.7,
          dateStr: 'Kemarin',
          comment: 'Crema tebal, pahitnya mantap! Sangat cocok dicampur susu atau dijadikan espresso.'),
      ReviewItem(
          userName: 'Bambang Tri',
          rating: 4.5,
          dateStr: '5 hari yang lalu',
          comment: 'Kopi hitam sejati khas Tanggamus, body tebal dan langsung bikin melek seharian.'),
    ],
    'Temanggung Robusta': [
      ReviewItem(
          userName: 'Joko Widodo',
          rating: 4.8,
          dateStr: '2 hari yang lalu',
          comment: 'Ada aroma malt dan manis gula merahnya. Robusta Temanggung memang juara!'),
      ReviewItem(
          userName: 'Annisa Nur',
          rating: 4.6,
          dateStr: 'Seminggu yang lalu',
          comment: 'Nikmat diseduh pakai Moka Pot, gurih dan beraroma kacang gurih.'),
    ],
    'Dampit Robusta': [
      ReviewItem(
          userName: 'Rian Febrian',
          rating: 4.7,
          dateStr: 'Hari ini',
          comment: 'Robusta Malang yang pahitnya bersih dan lembut di tenggorokan.'),
      ReviewItem(
          userName: 'Tari Pertiwi',
          rating: 4.5,
          dateStr: '3 hari yang lalu',
          comment: 'Seduhan tubruknya harum karamel dan cokelat bumi.'),
    ],
    'House Blend Pagi': [
      ReviewItem(
          userName: 'Dian Kusuma',
          rating: 4.9,
          dateStr: 'Kemarin',
          comment: 'Campuran Jawa-Sumatra yang seimbang banget. Manis cokelat susunya pas buat sarapan.'),
      ReviewItem(
          userName: 'Rizky Pratama',
          rating: 4.7,
          dateStr: '4 hari yang lalu',
          comment: 'Kopi harian langganan saya tiap pagi sebelum berangkat kerja!'),
    ],
    'Espresso Blend Sore': [
      ReviewItem(
          userName: 'Kevin Sanjaya',
          rating: 5.0,
          dateStr: 'Kemarin',
          comment: 'Crema tebal dan hazelnutnya berasa! Pas banget buat es kopi susu sore.'),
      ReviewItem(
          userName: 'Nabila Putri',
          rating: 4.8,
          dateStr: '2 hari yang lalu',
          comment: 'Aroma karamelnya wangi banget dan gak bikin kembung.'),
    ],
    'Roti Bakar Srikaya': [
      ReviewItem(
          userName: 'Dewi Lestari',
          rating: 5.0,
          dateStr: 'Hari ini',
          comment: 'Selai srikayanya harum dan manisnya pas. Sangat cocok buat teman ngopi!'),
      ReviewItem(
          userName: 'Agus Setiawan',
          rating: 4.8,
          dateStr: '3 hari yang lalu',
          comment: 'Rotinya empuk bermentega, selai srikayanya melimpah banget.'),
    ],
    'Pisang Goreng Keju': [
      ReviewItem(
          userName: 'Rian Febrian',
          rating: 4.8,
          dateStr: 'Kemarin',
          comment: 'Pisangnya manis dan kejunya melimpah banget! Renyah di luar lembut di dalam.'),
      ReviewItem(
          userName: 'Melati Sukma',
          rating: 4.9,
          dateStr: '5 hari yang lalu',
          comment: 'Taburan keju parut & susunya gokil melimpah, enak parah!'),
    ],
    'Singkong Keju': [
      ReviewItem(
          userName: 'Taufik Hidayat',
          rating: 4.7,
          dateStr: 'Hari ini',
          comment: 'Singkongnya merekah dan empuk banget. Gurih asin kejunya pas di lidah.'),
      ReviewItem(
          userName: 'Sari Indah',
          rating: 4.6,
          dateStr: '2 hari yang lalu',
          comment: 'Camilan gurih terbaik buat dampingi kopi robusta panas sore hari.'),
    ],
    'Pastel Spesial': [
      ReviewItem(
          userName: 'Eka Kurnia',
          rating: 4.8,
          dateStr: 'Kemarin',
          comment: 'Pastelnya renyah, isinya padat bihun, telur, dan sayur. Saus cabainya mantap!'),
      ReviewItem(
          userName: 'Dimas Anggara',
          rating: 4.6,
          dateStr: '4 hari yang lalu',
          comment: 'Kulitnya crispy berlipat, gurih dan pas banget dicocol saus cabai.'),
    ],
  };

  static final ValueNotifier<int> updateNotifier = ValueNotifier(0);

  static List<ReviewItem> getReviews(String itemName) {
    return _reviews[itemName] ?? [
      ReviewItem(
          userName: 'Penikmat Kopi',
          rating: 4.8,
          dateStr: 'Terbaru',
          comment: 'Sangat recommended! Rasa dan kualitasnya selalu konsisten dan memuaskan.'),
    ];
  }

  static void addReview(String itemName, ReviewItem review) {
    if (!_reviews.containsKey(itemName)) {
      _reviews[itemName] = [];
    }
    _reviews[itemName]!.insert(0, review);
    updateNotifier.value++;
  }
}
