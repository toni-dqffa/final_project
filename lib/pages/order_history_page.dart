import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../services/order_history_service.dart';
import 'receipt_page.dart';

/// Halaman Riwayat Pesanan dengan fitur Lihat Struk & Pesan Lagi.
class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pesanan')),
      body: ValueListenableBuilder<List<OrderRecord>>(
        valueListenable: OrderHistoryService.historyNotifier,
        builder: (context, orders, _) {
          if (orders.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Belum ada riwayat pesanan', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  SizedBox(height: 8),
                  Text('Pesanan Anda yang sudah selesai akan muncul di sini.'),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final dateStr =
                  '${order.dateTime.day.toString().padLeft(2, '0')}/${order.dateTime.month.toString().padLeft(2, '0')}/${order.dateTime.year} ${order.dateTime.hour.toString().padLeft(2, '0')}:${order.dateTime.minute.toString().padLeft(2, '0')}';

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(order.orderId,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0B3B2C))),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('LUNAS',
                                style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('Pemesan: ${order.customerName} • ${order.orderType}',
                          style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(dateStr, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                      const Divider(height: 20),
                      for (final item in order.items)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${item.name} (${item.quantity}x)', style: const TextStyle(fontSize: 13)),
                              Text('Rp ${formatPrice(item.subtotal)}', style: const TextStyle(fontSize: 13)),
                            ],
                          ),
                        ),
                      const Divider(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Pembayaran', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Rp ${formatPrice(order.grandTotal)}',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0B3B2C))),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.receipt_long, size: 16),
                              label: const Text('Lihat Struk'),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => ReceiptDialog(
                                    customerName: order.customerName,
                                    items: order.items,
                                    subtotal: order.subtotal,
                                    paymentMethod: order.paymentMethod,
                                    orderType: order.orderType,
                                    tableNumber: order.tableNumber,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0B3B2C),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.refresh, size: 16),
                              label: const Text('Pesan Lagi'),
                              onPressed: () {
                                for (final item in order.items) {
                                  CartService.add(
                                    name: item.name,
                                    price: item.price,
                                    quantity: item.quantity,
                                    details: item.details,
                                    image: item.image,
                                  );
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Menu pesanan dimasukkan kembali ke keranjang!'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
