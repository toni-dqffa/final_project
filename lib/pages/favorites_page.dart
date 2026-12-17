import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../models/snack.dart';
import '../services/favorite_service.dart';
import '../widgets/coffee_tile.dart';
import '../widgets/snack_tile.dart';

/// Halaman Daftar Item Favorit Saya.
class FavoritesPage extends StatelessWidget {
  final List<Coffee> coffees;
  final List<Snack> snacks;

  const FavoritesPage({
    super.key,
    required this.coffees,
    required this.snacks,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorit Saya')),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: FavoriteService.favoritesNotifier,
        builder: (context, favs, _) {
          final favCoffees = coffees.where((c) => favs.contains(c.name)).toList();
          final favSnacks = snacks.where((s) => favs.contains(s.name)).toList();

          if (favCoffees.isEmpty && favSnacks.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Belum ada menu favorit', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  SizedBox(height: 8),
                  Text('Tekan ikon ❤️ pada kopi atau camilan untuk menyimpannya ke sini!'),
                ],
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (favCoffees.isNotEmpty) ...[
                const Text('Kopi Favorit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                for (final c in favCoffees) CoffeeTile(coffee: c),
                const SizedBox(height: 20),
              ],
              if (favSnacks.isNotEmpty) ...[
                const Text('Camilan Favorit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                for (final s in favSnacks) SnackTile(snack: s),
              ],
            ],
          );
        },
      ),
    );
  }
}
