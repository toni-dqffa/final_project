import 'package:flutter/material.dart';

/// Layanan manajemen menu favorit.
class FavoriteService {
  static final ValueNotifier<Set<String>> favoritesNotifier = ValueNotifier({});

  static bool isFavorite(String name) {
    return favoritesNotifier.value.contains(name);
  }

  static void toggle(String name) {
    final current = Set<String>.from(favoritesNotifier.value);
    if (current.contains(name)) {
      current.remove(name);
    } else {
      current.add(name);
    }
    favoritesNotifier.value = current;
  }
}
