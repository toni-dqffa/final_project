import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../services/cart_service.dart';
import '../services/favorite_service.dart';
import '../services/review_service.dart';
import 'cart_page.dart';

/// Halaman Detail Kopi dengan Ulasan Pembeli dan Tambah Favorit.
class DetailPage extends StatefulWidget {
  final Coffee coffee;
  const DetailPage({super.key, required this.coffee});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.coffee.name),
        backgroundColor: widget.coffee.color,
        foregroundColor: Colors.white,
        actions: [
          ValueListenableBuilder<Set<String>>(
            valueListenable: FavoriteService.favoritesNotifier,
            builder: (context, favs, _) {
              final isFav = favs.contains(widget.coffee.name);
              return IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : Colors.white),
                onPressed: () => FavoriteService.toggle(widget.coffee.name),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ValueListenableBuilder<int>(
            valueListenable: ReviewService.updateNotifier,
            builder: (context, _, __) {
              final reviews = ReviewService.getReviews(widget.coffee.name);
              return ListView(children: [
                SizedBox(
                  height: 220,
                  child: Image.network(
                    widget.coffee.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [widget.coffee.color, widget.coffee.color.withValues(alpha: 0.7)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.coffee, size: 64, color: Colors.white),
                          const SizedBox(height: 8),
                          Text(widget.coffee.name,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(widget.coffee.name, style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(Icons.place, size: 16),
                      const SizedBox(width: 4),
                      Expanded(child: Text(widget.coffee.origin)),
                      const Icon(Icons.star_rounded, color: Colors.amber),
                      Text('${widget.coffee.rating}'),
                    ]),
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(children: [
                          _row('Jenis', widget.coffee.category),
                          _row('Tingkat sangrai', widget.coffee.roast),
                          _row('Harga', widget.coffee.priceText),
                          _row('Seduh', widget.coffee.brew),
                        ]),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Catatan rasa', style: t.titleMedium),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final n in widget.coffee.notes) Chip(label: Text(n)),
                    ]),
                    const SizedBox(height: 16),
                    Text('Tentang kopi ini', style: t.titleMedium),
                    const SizedBox(height: 8),
                    Text(widget.coffee.description, style: t.bodyLarge),
                    const SizedBox(height: 24),

                    // Seksi Ulasan Pembeli
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('⭐ Ulasan Pembeli (${reviews.length})',
                                  style: t.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0B3B2C),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                ),
                                icon: const Icon(Icons.rate_review, size: 16),
                                label: const Text('Tulis Ulasan', style: TextStyle(fontSize: 12)),
                                onPressed: () => _showAddReviewDialog(context),
                              ),
                            ],
                          ),
                          const Divider(height: 16),
                          for (final r in reviews)
                            Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              elevation: 0,
                              color: Colors.grey.shade50,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const CircleAvatar(
                                              radius: 12,
                                              backgroundColor: Color(0xFF0B3B2C),
                                              child: Icon(Icons.person, size: 14, color: Colors.white),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(r.userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(Icons.star, color: Colors.amber, size: 14),
                                            Text(' ${r.rating}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(r.comment, style: const TextStyle(fontSize: 13)),
                                    const SizedBox(height: 4),
                                    Text(r.dateStr, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ]),
                ),
              ]);
            },
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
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
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.coffee.color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Tambah ke Keranjang', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            onPressed: () => _showOrderSheet(context),
          ),
        ),
      ),
    );
  }

  void _showAddReviewDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final commentCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tulis Ulasan Pembeli'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Anda', hintText: 'Masukkan nama Anda', isDense: true),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: commentCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Ulasan / Komentar', hintText: 'Tulis kesan rasa kopi...', isDense: true),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0B3B2C),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final name = nameCtrl.text.trim().isEmpty ? 'Pembeli' : nameCtrl.text.trim();
              final comment = commentCtrl.text.trim();
              if (comment.isNotEmpty) {
                ReviewService.addReview(
                  widget.coffee.name,
                  ReviewItem(userName: name, rating: 5.0, dateStr: 'Hari ini', comment: comment),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Ulasan Anda berhasil dikirim!'), duration: Duration(seconds: 1)),
                );
              }
            },
            child: const Text('Kirim Ulasan'),
          ),
        ],
      ),
    );
  }

  void _showOrderSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _OrderBottomSheet(coffee: widget.coffee),
    );
  }

  Widget _row(String k, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: 120, child: Text(k, style: const TextStyle(fontWeight: FontWeight.w600))),
      Expanded(child: Text(v)),
    ]),
  );
}

class _OrderBottomSheet extends StatefulWidget {
  final Coffee coffee;
  const _OrderBottomSheet({required this.coffee});

  @override
  State<_OrderBottomSheet> createState() => _OrderBottomSheetState();
}

class _OrderBottomSheetState extends State<_OrderBottomSheet> {
  int _quantity = 1;
  String _temperature = 'Es';
  String _sugar = 'Normal';

  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.coffee.price * _quantity;
    final priceStr = formatPrice(totalPrice);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Pesan ${widget.coffee.name}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Jumlah Cangkir', style: TextStyle(fontWeight: FontWeight.w600)),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                  ),
                  Text('$_quantity', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () => setState(() => _quantity++),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Suhu', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Row(
            children: ['Es', 'Panas'].map((temp) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(temp),
                  selected: _temperature == temp,
                  onSelected: (_) => setState(() => _temperature = temp),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const Text('Level Gula', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: ['Normal', 'Sedikit', 'Tanpa Gula'].map((sugar) {
              return ChoiceChip(
                label: Text(sugar),
                selected: _sugar == sugar,
                onSelected: (_) => setState(() => _sugar = sugar),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Subtotal', style: TextStyle(color: Colors.grey)),
                  Text('Rp $priceStr',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold, color: Colors.brown)),
                ],
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.coffee.color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                icon: const Icon(Icons.shopping_cart),
                label: const Text('+ Keranjang'),
                onPressed: () {
                  CartService.add(
                    name: widget.coffee.name,
                    price: widget.coffee.price,
                    quantity: _quantity,
                    details: '$_temperature, Gula $_sugar',
                    image: widget.coffee.image,
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      duration: const Duration(milliseconds: 1200),
                      content: Text('${widget.coffee.name} ditambahkan ke keranjang!'),
                      backgroundColor: const Color(0xFF0B3B2C),
                      action: SnackBarAction(
                        label: 'LIHAT',
                        textColor: Colors.amber,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CartPage()),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
