import 'package:flutter/material.dart';

/// Model data kopi. Struktur sama dengan JSON sehingga mudah
/// dipakai ulang saat data berasal dari API.
class Coffee {
  final int id;
  final String name, origin, category, roast, description, brew, image;
  final int price;
  final double rating;
  final List<String> notes;
  final Color color;

  const Coffee({
    required this.id, required this.name, required this.origin,
    required this.category, required this.roast, required this.description,
    required this.brew, required this.price, required this.rating,
    required this.notes, required this.color, required this.image,
  });

  factory Coffee.fromJson(Map<String, dynamic> j) => Coffee(
    id: j['id'],
    name: j['name'],
    origin: j['origin'],
    category: j['category'],
    roast: j['roast'],
    description: j['description'],
    brew: j['brew'],
    price: j['price'],
    rating: (j['rating'] as num).toDouble(),
    notes: List<String>.from(j['notes']),
    color: Color(int.parse('FF${(j['color'] as String).substring(1)}', radix: 16)),
    image: j['image'] ?? 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?auto=format&fit=crop&w=500&q=80',
  );

  String get priceText {
    final s = price.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
      b.write(s[i]);
    }
    return 'Rp $b / 250 g';
  }
}
