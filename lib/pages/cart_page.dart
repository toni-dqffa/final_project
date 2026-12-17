import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../services/order_history_service.dart';
import '../widgets/app_image.dart';
import 'receipt_page.dart';

/// Halaman Keranjang Belanja & Checkout dengan Tipe Pesanan (Dine In / Takeaway), No. Meja, & Opsi Pembayaran.
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _tableController = TextEditingController();
  String _paymentMethod = 'QRIS';
  String _orderType = 'Dine In'; // Dine In / Takeaway

  @override
  void dispose() {
    _nameController.dispose();
    _tableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Pesanan')),
      body: ValueListenableBuilder<List<CartItem>>(
        valueListenable: CartService.itemsNotifier,
        builder: (context, items, _) {
          if (items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Keranjang masih kosong', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  SizedBox(height: 8),
                  Text('Yuk pilih kopi dan camilan favoritmu!'),
                ],
              ),
            );
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: AppImage(
                            url: item.image,
                            width: 50,
                            height: 50,
                            title: item.name,
                          ),
                        ),
                        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${item.details}\n${item.quantity}x @ Rp ${formatPrice(item.price)}'),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Rp ${formatPrice(item.subtotal)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0B3B2C))),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () => CartService.remove(index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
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
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tipe Pesanan (Dine In vs Takeaway)
                      Row(
                        children: [
                          Expanded(
                            child: ChoiceChip(
                              avatar: const Icon(Icons.restaurant, size: 18),
                              label: const Text('Makan di Tempat'),
                              selected: _orderType == 'Dine In',
                              onSelected: (_) => setState(() => _orderType = 'Dine In'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ChoiceChip(
                              avatar: const Icon(Icons.takeout_dining, size: 18),
                              label: const Text('Dibawa Pulang'),
                              selected: _orderType == 'Takeaway',
                              onSelected: (_) => setState(() => _orderType = 'Takeaway'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _nameController,
                              decoration: InputDecoration(
                                labelText: 'Nama Pemesan',
                                hintText: 'Nama Anda',
                                prefixIcon: const Icon(Icons.person_outline),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                isDense: true,
                              ),
                            ),
                          ),
                          if (_orderType == 'Dine In') ...[
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 110,
                              child: TextField(
                                controller: _tableController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: 'No. Meja',
                                  hintText: 'Misal: 05',
                                  prefixIcon: const Icon(Icons.table_restaurant),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text('Metode Pembayaran', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildPaymentChip('QRIS', Icons.qr_code_scanner),
                          const SizedBox(width: 8),
                          _buildPaymentChip('Tunai / Cash', Icons.payments),
                          const SizedBox(width: 8),
                          _buildPaymentChip('Transfer', Icons.account_balance),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Pembayaran', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                          Text('Rp ${formatPrice(CartService.totalPrice)}',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2C))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0B3B2C),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () => _handleCheckout(context),
                          child: Text('Bayar via $_paymentMethod',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPaymentChip(String label, IconData icon) {
    final isSelected = _paymentMethod == label;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _paymentMethod = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF0B3B2C) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? const Color(0xFF0B3B2C) : Colors.grey.shade300,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, size: 20, color: isSelected ? Colors.white : Colors.black87),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleCheckout(BuildContext context) {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon masukkan Nama Pemesan terlebih dahulu!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final tableNum = _tableController.text.trim().isEmpty ? '-' : _tableController.text.trim();
    final currentItems = List<CartItem>.from(CartService.itemsNotifier.value);
    final currentSubtotal = CartService.totalPrice;
    final tax = (currentSubtotal * 0.1).toInt();
    final grandTotal = currentSubtotal + tax;
    final now = DateTime.now();
    final orderId = 'CHK-${now.millisecondsSinceEpoch.toString().substring(7)}';

    // Record order in history
    final orderRecord = OrderRecord(
      orderId: orderId,
      customerName: name,
      orderType: _orderType == 'Dine In' ? 'Makan di Tempat' : 'Dibawa Pulang',
      tableNumber: tableNum,
      paymentMethod: _paymentMethod,
      dateTime: now,
      items: currentItems,
      subtotal: currentSubtotal,
      tax: tax,
      grandTotal: grandTotal,
    );

    if (_paymentMethod == 'QRIS') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Scan QRIS untuk Bayar'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Total: Rp ${formatPrice(grandTotal)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0B3B2C))),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.qr_code_2, size: 160, color: Color(0xFF0B3B2C)),
                    SizedBox(height: 8),
                    Text('Scan QRIS Kopi Nusantara', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B3B2C),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                OrderHistoryService.addOrder(orderRecord);
                CartService.clear();
                Navigator.pop(context); // Close QR Dialog
                Navigator.pop(context); // Close CartPage
                _showReceipt(orderRecord);
              },
              child: const Text('Konfirmasi Pembayaran'),
            ),
          ],
        ),
      );
    } else {
      OrderHistoryService.addOrder(orderRecord);
      CartService.clear();
      Navigator.pop(context); // Close CartPage
      _showReceipt(orderRecord);
    }
  }

  void _showReceipt(OrderRecord order) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ReceiptDialog(
        customerName: order.customerName,
        items: order.items,
        subtotal: order.subtotal,
        paymentMethod: order.paymentMethod,
        orderType: order.orderType,
        tableNumber: order.tableNumber,
      ),
    );
  }
}
