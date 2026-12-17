import 'package:flutter/material.dart';
import 'models/coffee.dart';
import 'models/snack.dart';
import 'pages/about_page.dart';
import 'pages/cart_page.dart';
import 'pages/favorites_page.dart';
import 'pages/home_page.dart';
import 'pages/list_page.dart';
import 'pages/location_page.dart';
import 'pages/order_history_page.dart';
import 'services/cart_service.dart';
import 'services/coffee_repository.dart';
import 'services/snack_repository.dart';

void main() => runApp(const KopiApp());

class KopiApp extends StatelessWidget {
  const KopiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kopi Nusantara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B3B2C),
          primary: const Color(0xFF0B3B2C),
          secondary: const Color(0xFFC69749),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      home: const RootPage(),
    );
  }
}

/// Kerangka utama dengan NavigationBar (Beranda, Jelajah, Favorit, Tentang).
class RootPage extends StatefulWidget {
  const RootPage({super.key});
  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  late final Future<List<dynamic>> _data = Future.wait([
    CoffeeRepository.load(),
    SnackRepository.load(),
  ]);
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _data,
      builder: (context, snap) {
        if (snap.hasError) {
          return const Scaffold(body: Center(child: Text('Data gagal dimuat.')));
        }
        if (!snap.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final coffees = snap.data![0] as List<Coffee>;
        final snacks = snap.data![1] as List<Snack>;
        final pages = [
          HomePage(coffees: coffees, snacks: snacks),
          ListPage(title: 'Jelajah Kopi & Camilan', coffees: coffees, snacks: snacks),
          FavoritesPage(coffees: coffees, snacks: snacks),
          const AboutPage(),
        ];
        return Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFF0B3B2C),
            foregroundColor: Colors.white,
            elevation: 0,
            title: const Row(
              children: [
                Icon(Icons.coffee, color: Colors.amber),
                SizedBox(width: 8),
                Text('Kopi Nusantara', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.location_on_outlined),
                tooltip: 'Lokasi Kedai',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LocationPage()),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.history),
                tooltip: 'Riwayat Pesanan',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OrderHistoryPage()),
                ),
              ),
            ],
          ),
          body: IndexedStack(index: _index, children: pages),
          floatingActionButton: ValueListenableBuilder<List<CartItem>>(
            valueListenable: CartService.itemsNotifier,
            builder: (context, items, _) {
              if (items.isEmpty) return const SizedBox.shrink();
              return FloatingActionButton.extended(
                backgroundColor: const Color(0xFF0B3B2C),
                foregroundColor: Colors.white,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartPage()),
                ),
                icon: const Icon(Icons.shopping_cart),
                label: Text('Keranjang (${CartService.totalItems}) • Rp ${formatPrice(CartService.totalPrice)}'),
              );
            },
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Beranda'),
              NavigationDestination(icon: Icon(Icons.search), label: 'Jelajah'),
              NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorit'),
              NavigationDestination(icon: Icon(Icons.info_outline), label: 'Tentang'),
            ],
          ),
        );
      },
    );
  }
}
