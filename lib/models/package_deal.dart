import 'package:flutter/material.dart';

/// Model Paket Hemat Kopi & Camilan Berdiskon.
class PackageDeal {
  final int id;
  final String name, itemsSummary, image, badge;
  final int originalPrice;
  final int discountPrice;
  final Color color;

  const PackageDeal({
    required this.id,
    required this.name,
    required this.itemsSummary,
    required this.image,
    required this.badge,
    required this.originalPrice,
    required this.discountPrice,
    required this.color,
  });

  int get savings => originalPrice - discountPrice;
}

const List<PackageDeal> samplePackageDeals = [
  PackageDeal(
    id: 1,
    name: 'Paket Single Hemat',
    itemsSummary: '1x Gayo Aceh + 1x Roti Bakar',
    image: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?auto=format&fit=crop&w=500&q=80',
    badge: 'DISCON 18%',
    originalPrice: 120000,
    discountPrice: 99000,
    color: Color(0xFF0B3B2C),
  ),
  PackageDeal(
    id: 2,
    name: 'Paket Berdua Mabar',
    itemsSummary: '2x Toraja + 2x Pisang Keju',
    image: 'https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=500&q=80',
    badge: 'DISCON 21%',
    originalPrice: 254000,
    discountPrice: 199000,
    color: Color(0xFF0B3B2C),
  ),
  PackageDeal(
    id: 3,
    name: 'Paket Ngopi Senja',
    itemsSummary: '1x Espresso + 1x Singkong Keju',
    image: 'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?auto=format&fit=crop&w=500&q=80',
    badge: 'DISCON 20%',
    originalPrice: 100000,
    discountPrice: 79000,
    color: Color(0xFF0B3B2C),
  ),
];
