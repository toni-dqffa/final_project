import 'package:flutter/material.dart';
import '../models/package_deal.dart';
import '../services/cart_service.dart';
import '../widgets/app_image.dart';
import 'cart_page.dart';

/// Halaman Detail Paket Promo Diskon.
class PackageDetailPage extends StatelessWidget {
  final PackageDeal packageDeal;
  const PackageDetailPage({super.key, required this.packageDeal});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(packageDeal.name),
        backgroundColor: const Color(0xFF0B3B2C),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AppImage(
                  url: packageDeal.image,
                  height: 220,
                  width: double.infinity,
                  fallbackColor: packageDeal.color,
                  fallbackIcon: Icons.card_giftcard,
                  title: packageDeal.name,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      packageDeal.name,
                      style: t.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      packageDeal.badge,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.inventory_2_outlined, color: Color(0xFF0B3B2C)),
                          SizedBox(width: 8),
                          Text('Isi Kombinasi Paket:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                      const Divider(height: 20),
                      Text(packageDeal.itemsSummary, style: const TextStyle(fontSize: 15, height: 1.4)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.savings_outlined, color: Colors.green),
                          const SizedBox(width: 8),
                          Text(
                            'Hemat Rp ${formatPrice(packageDeal.savings)}!',
                            style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Rincian Harga', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Harga Normal'),
                          Text(
                            'Rp ${formatPrice(packageDeal.originalPrice)}',
                            style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Harga Promo Paket', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                            'Rp ${formatPrice(packageDeal.discountPrice)}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0B3B2C)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0B3B2C),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Pesan Paket Ini Sekarang', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            onPressed: () {
              CartService.add(
                name: packageDeal.name,
                price: packageDeal.discountPrice,
                quantity: 1,
                details: '${packageDeal.itemsSummary} (${packageDeal.badge})',
                image: packageDeal.image,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  duration: const Duration(milliseconds: 1200),
                  content: Text('${packageDeal.name} ditambahkan ke keranjang!'),
                  backgroundColor: const Color(0xFF0B3B2C),
                  action: SnackBarAction(
                    label: 'LIHAT',
                    textColor: Colors.amber,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartPage()),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
