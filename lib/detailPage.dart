import 'package:flutter/material.dart';
import 'package:tugas5/food.dart';

const _brand = Color(0xFFC8102E); // merah

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.food});

  final Food food;

  void _onChoose(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${food.name} ditambahkan ke pesanan!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 300,
            backgroundColor: _brand,
            foregroundColor: Colors.white,
            title: const Text('Detail Menu'),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: food.name,
                child: FoodImage(food: food),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MENU JOFFI RAMEN',
                    style: textTheme.labelMedium?.copyWith(
                      color: _brand,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.6,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    food.name,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Chip(
                    label: Text(food.priceLabel),
                    backgroundColor: const Color(0xFFFCE4E8),
                    labelStyle: const TextStyle(
                      color: _brand,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                    side: BorderSide.none,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Deskripsi Menu',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    food.description,
                    style: textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: FilledButton.icon(
          onPressed: () => _onChoose(context),
          icon: const Icon(Icons.shopping_cart_outlined),
          label: const Text('Pesan Menu'),
          style: FilledButton.styleFrom(
            backgroundColor: _brand,
            minimumSize: const Size.fromHeight(52),
          ),
        ),
      ),
    );
  }
}
