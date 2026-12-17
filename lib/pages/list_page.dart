import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../models/snack.dart';
import '../widgets/coffee_tile.dart';
import '../widgets/snack_tile.dart';

/// Halaman 2: Daftar kopi dan camilan dengan pencarian & tab.
class ListPage extends StatefulWidget {
  final String title;
  final List<Coffee> coffees;
  final List<Snack>? snacks;
  const ListPage({super.key, required this.title, required this.coffees, this.snacks});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> with SingleTickerProviderStateMixin {
  String _q = '';
  late final TabController _tabController = TabController(
    length: widget.snacks != null ? 2 : 1,
    initialIndex: widget.title == 'Camilan' ? 1 : 0,
    vsync: this,
  );

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shownCoffees = widget.coffees
        .where((c) => c.name.toLowerCase().contains(_q.toLowerCase()))
        .toList();
    final shownSnacks = widget.snacks
        ?.where((s) => s.name.toLowerCase().contains(_q.toLowerCase()))
        .toList() ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        bottom: widget.snacks != null
            ? TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Kopi Nusantara'),
                  Tab(text: 'Camilan / Snack'),
                ],
              )
            : null,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: InputDecoration(
                  hintText: 'Cari nama kopi atau camilan',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            Expanded(
              child: widget.snacks != null
                  ? TabBarView(
                      controller: _tabController,
                      children: [
                        _buildCoffeeList(shownCoffees),
                        _buildSnackList(shownSnacks),
                      ],
                    )
                  : _buildCoffeeList(shownCoffees),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildCoffeeList(List<Coffee> coffees) {
    if (coffees.isEmpty) {
      return const Center(child: Text('Kopi tidak ditemukan.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      itemCount: coffees.length,
      itemBuilder: (_, i) => CoffeeTile(coffee: coffees[i]),
    );
  }

  Widget _buildSnackList(List<Snack> snacks) {
    if (snacks.isEmpty) {
      return const Center(child: Text('Camilan tidak ditemukan.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      itemCount: snacks.length,
      itemBuilder: (_, i) => SnackTile(snack: snacks[i]),
    );
  }
}
