import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final int price;
  int quantity;
  final String details;
  final String image;

  CartItem({
    required this.name,
    required this.price,
    required this.quantity,
    required this.details,
    required this.image,
  });

  int get subtotal => price * quantity;
}

class CartService {
  static final ValueNotifier<List<CartItem>> itemsNotifier = ValueNotifier([]);

  static void add({
    required String name,
    required int price,
    required int quantity,
    required String details,
    required String image,
  }) {
    final current = List<CartItem>.from(itemsNotifier.value);
    final index = current.indexWhere((i) => i.name == name && i.details == details);
    if (index >= 0) {
      current[index].quantity += quantity;
    } else {
      current.add(CartItem(
        name: name,
        price: price,
        quantity: quantity,
        details: details,
        image: image,
      ));
    }
    itemsNotifier.value = current;
  }

  static void remove(int index) {
    final current = List<CartItem>.from(itemsNotifier.value);
    current.removeAt(index);
    itemsNotifier.value = current;
  }

  static void clear() {
    itemsNotifier.value = [];
  }

  static int get totalItems {
    return itemsNotifier.value.fold(0, (sum, i) => sum + i.quantity);
  }

  static int get totalPrice {
    return itemsNotifier.value.fold(0, (sum, i) => sum + i.subtotal);
  }
}

String formatPrice(int p) {
  final s = p.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return b.toString();
}
