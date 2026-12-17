import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../pages/detail_page.dart';
import '../services/favorite_service.dart';
import 'app_image.dart';

/// Kartu kopi yang dipakai di halaman beranda dan daftar.
class CoffeeTile extends StatelessWidget {
  final Coffee coffee;
  const CoffeeTile({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: 56,
            height: 56,
            child: AppImage(
              url: coffee.image,
              width: 56,
              height: 56,
              fallbackColor: coffee.color,
              fallbackIcon: Icons.coffee,
              title: coffee.name,
            ),
          ),
        ),
        title: Text(coffee.name, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        subtitle: Text('${coffee.origin}\n${coffee.category} • ${coffee.priceText}'),
        isThreeLine: true,
        trailing: ValueListenableBuilder<Set<String>>(
          valueListenable: FavoriteService.favoritesNotifier,
          builder: (context, favs, _) {
            final isFav = favs.contains(coffee.name);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey,
                    size: 20,
                  ),
                  onPressed: () => FavoriteService.toggle(coffee.name),
                ),
                const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                Text(coffee.rating.toString()),
              ],
            );
          },
        ),
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => DetailPage(coffee: coffee))),
      ),
    );
  }
}
