import 'package:flutter/material.dart';

/// Model Lokasi Kedai.
class LocationItem {
  final String name;
  final String address;
  final String hours;
  final String phone;
  final String image;

  const LocationItem({
    required this.name,
    required this.address,
    required this.hours,
    required this.phone,
    required this.image,
  });
}

const List<LocationItem> cafeLocations = [
  LocationItem(
    name: 'Kopi Nusantara - Cabang Malioboro',
    address: 'Jl. Malioboro No. 123, Sleman, Yogyakarta',
    hours: 'Setiap Hari: 07.00 - 23.00 WIB',
    phone: '(0274) 555-7420',
    image: 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=600&q=80',
  ),
  LocationItem(
    name: 'Kopi Nusantara - Cabang Senopati',
    address: 'Jl. Senopati No. 45, Kebayoran Baru, Jakarta Selatan',
    hours: 'Setiap Hari: 08.00 - 22.00 WIB',
    phone: '(021) 789-1234',
    image: 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=600&q=80',
  ),
  LocationItem(
    name: 'Kopi Nusantara - Cabang Dago',
    address: 'Jl. Ir. H. Juanda No. 88, Dago, Bandung',
    hours: 'Setiap Hari: 07.30 - 22.30 WIB',
    phone: '(022) 420-9988',
    image: 'https://images.unsplash.com/photo-1442512595331-e89e73853f31?w=600&q=80',
  ),
  LocationItem(
    name: 'Kopi Nusantara - Cabang Gubeng',
    address: 'Jl. Pemuda No. 12, Gubeng, Surabaya',
    hours: 'Setiap Hari: 08.00 - 23.00 WIB',
    phone: '(031) 531-4455',
    image: 'https://images.unsplash.com/photo-1497636577773-f1231844b336?w=600&q=80',
  ),
];

/// Halaman Daftar Lokasi Kedai Kopi Nusantara.
class LocationPage extends StatelessWidget {
  const LocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lokasi Kedai Kopi')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cafeLocations.length,
        itemBuilder: (context, index) {
          final loc = cafeLocations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    loc.image,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(height: 150, color: const Color(0xFF0B3B2C)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(loc.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.location_on, size: 18, color: Color(0xFF0B3B2C)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(loc.address, style: const TextStyle(fontSize: 13))),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 18, color: Colors.orange),
                          const SizedBox(width: 8),
                          Text(loc.hours, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.phone, size: 18, color: Colors.green),
                          const SizedBox(width: 8),
                          Text(loc.phone, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.map_outlined),
                          label: const Text('Buka di Google Maps'),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Membuka rute ke ${loc.name}...'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
