import 'package:flutter/material.dart';

/// Model data camilan/snack pendamping kopi.
class Snack {
  final int id;
  final String name, category, description, image;
  final int price;
  final double rating;
  final Color color;

  const Snack({
    required this.id, required this.name, required this.category,
    required this.description, required this.image, required this.price,
    required this.rating, required this.color,
  });

  factory Snack.fromJson(Map<String, dynamic> j) => Snack(
    id: j['id'],
    name: j['name'],
    category: j['category'],
    description: j['description'],
    image: j['image'] ?? 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=500&q=80',
    price: j['price'],
    rating: (j['rating'] as num).toDouble(),
    color: Color(int.parse('FF${(j['color'] as String).substring(1)}', radix: 16)),
  );

  String get priceText {
    final s = price.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
      b.write(s[i]);
    }
    return 'Rp $b';
  }
}
