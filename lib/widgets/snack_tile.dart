import 'package:flutter/material.dart';
import '../models/snack.dart';
import '../pages/snack_detail_page.dart';
import '../services/favorite_service.dart';
import 'app_image.dart';

/// Kartu camilan yang dipakai di beranda atau daftar.
class SnackTile extends StatelessWidget {
  final Snack snack;
  const SnackTile({super.key, required this.snack});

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
              url: snack.image,
              width: 56,
              height: 56,
              fallbackColor: snack.color,
              fallbackIcon: Icons.fastfood,
              title: snack.name,
            ),
          ),
        ),
        title: Text(snack.name, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        subtitle: Text('${snack.category}\n${snack.priceText}'),
        isThreeLine: true,
        trailing: ValueListenableBuilder<Set<String>>(
          valueListenable: FavoriteService.favoritesNotifier,
          builder: (context, favs, _) {
            final isFav = favs.contains(snack.name);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey,
                    size: 20,
                  ),
                  onPressed: () => FavoriteService.toggle(snack.name),
                ),
                const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                Text(snack.rating.toString()),
              ],
            );
          },
        ),
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => SnackDetailPage(snack: snack))),
      ),
    );
  }
}
