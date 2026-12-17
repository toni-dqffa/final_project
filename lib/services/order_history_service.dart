import 'package:flutter/material.dart';
import 'cart_service.dart';

/// Model Rekaman Riwayat Pesanan.
class OrderRecord {
  final String orderId;
  final String customerName;
  final String orderType; // Dine In (Makan di Tempat) atau Takeaway (Dibawa Pulang)
  final String tableNumber;
  final String paymentMethod;
  final DateTime dateTime;
  final List<CartItem> items;
  final int subtotal;
  final int tax;
  final int grandTotal;

  OrderRecord({
    required this.orderId,
    required this.customerName,
    required this.orderType,
    required this.tableNumber,
    required this.paymentMethod,
    required this.dateTime,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.grandTotal,
  });
}

/// Layanan Penyimpanan Riwayat Pesanan.
class OrderHistoryService {
  static final ValueNotifier<List<OrderRecord>> historyNotifier = ValueNotifier([]);

  static void addOrder(OrderRecord order) {
    final current = List<OrderRecord>.from(historyNotifier.value);
    current.insert(0, order); // Pesanan terbaru di paling atas
    historyNotifier.value = current;
  }
}
