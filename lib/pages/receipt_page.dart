import 'package:flutter/material.dart';
import '../services/cart_service.dart';

/// Halaman/Modal Struk Pembayaran Bergaya Nota Thermal (seperti gambar referensi).
class ReceiptDialog extends StatelessWidget {
  final String customerName;
  final List<CartItem> items;
  final int subtotal;
  final String paymentMethod;
  final String orderType;
  final String tableNumber;

  const ReceiptDialog({
    super.key,
    required this.customerName,
    required this.items,
    required this.subtotal,
    required this.paymentMethod,
    this.orderType = 'Dine In (Makan di Tempat)',
    this.tableNumber = '-',
  });

  @override
  Widget build(BuildContext context) {
    final tax = (subtotal * 0.1).toInt();
    final grandTotal = subtotal + tax;
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    final orderId = 'CHK-${now.millisecondsSinceEpoch.toString().substring(7)}';

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFFAF8F5), // Kertas nota
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Logo & Nama Kedai
              const CircleAvatar(
                radius: 26,
                backgroundColor: Color(0xFF0B3B2C),
                child: Icon(Icons.coffee, size: 28, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text('KOPI NUSANTARA',
                  style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2)),
              const Text('Jl. Malioboro No. 123, Yogyakarta',
                  style: TextStyle(fontFamily: 'monospace', fontSize: 11, color: Colors.grey)),
              const Text('(0274) 555-7420',
                  style: TextStyle(fontFamily: 'monospace', fontSize: 11, color: Colors.grey)),
              const SizedBox(height: 12),
              _dashedLine(),
              const SizedBox(height: 8),
              // Meta Transaksi
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('ID: $orderId', style: const TextStyle(fontFamily: 'monospace', fontSize: 11)),
                  Text(dateStr, style: const TextStyle(fontFamily: 'monospace', fontSize: 11)),
                ],
              ),
              const SizedBox(height: 2),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Pemesan: $customerName',
                    style: const TextStyle(
                        fontFamily: 'monospace', fontSize: 11, fontWeight: FontWeight.bold)),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Tipe: $orderType ${tableNumber != '-' ? "(Meja $tableNumber)" : ""}',
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 11, color: Colors.grey)),
              ),
              const SizedBox(height: 8),
              _dashedLine(),
              const SizedBox(height: 12),
              // Daftar Item
              for (final item in items) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text('${item.name} (${item.quantity}x)',
                          style: const TextStyle(
                              fontFamily: 'monospace', fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                    Text('Rp ${formatPrice(item.subtotal)}',
                        style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(item.details,
                        style: const TextStyle(fontFamily: 'monospace', fontSize: 10, color: Colors.grey)),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              _dashedLine(),
              const SizedBox(height: 8),
              // Rincian Pembayaran
              _receiptRow('Subtotal', 'Rp ${formatPrice(subtotal)}'),
              _receiptRow('PPn (10%)', 'Rp ${formatPrice(tax)}'),
              const SizedBox(height: 4),
              _receiptRow('Total', 'Rp ${formatPrice(grandTotal)}', isBold: true),
              const SizedBox(height: 8),
              _dashedLine(),
              const SizedBox(height: 8),
              // Metode Bayar
              _receiptRow('Metode Bayar', paymentMethod),
              _receiptRow('Status', 'LUNAS (PAID)', isBold: true),
              const SizedBox(height: 12),
              _dashedLine(),
              const SizedBox(height: 16),
              // Ucapan Terima Kasih
              const Text('Terima kasih telah berkunjung!',
                  style: TextStyle(
                      fontFamily: 'monospace', fontSize: 12, fontWeight: FontWeight.bold)),
              const Text('Kopi Nusantara',
                  style: TextStyle(fontFamily: 'monospace', fontSize: 11, color: Colors.grey)),
              const SizedBox(height: 12),
              // Barcode Struk
              const Icon(Icons.qr_code_2, size: 60, color: Color(0xFF0B3B2C)),
              const SizedBox(height: 20),
              // Tombol Cetak / Selesai
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0B3B2C),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Selesai & Cetak Struk'),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Struk berhasil disimpan!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dashedLine() {
    return const Text(
      '----------------------------------------',
      maxLines: 1,
      overflow: TextOverflow.clip,
      style: TextStyle(fontFamily: 'monospace', color: Colors.grey, letterSpacing: 1),
    );
  }

  Widget _receiptRow(String label, String val, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: isBold ? 13 : 12,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(val,
              style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: isBold ? 14 : 12,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                  color: isBold ? const Color(0xFF0B3B2C) : Colors.black87)),
        ],
      ),
    );
  }
}
