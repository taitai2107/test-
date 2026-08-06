import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../models/product.dart';
import '../store/shop_store.dart';
import '../widgets/product_card.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({required this.store, super.key});

  final ShopStore store;

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  var _query = '';
  var _category = 'Tất cả';

  List<Product> get _filtered => products.where((product) {
        final matchesCategory =
            _category == 'Tất cả' || product.category == _category;
        final normalizedQuery = _query.trim().toLowerCase();
        final matchesQuery = normalizedQuery.isEmpty ||
            product.name.toLowerCase().contains(normalizedQuery) ||
            product.category.toLowerCase().contains(normalizedQuery);
        return matchesCategory && matchesQuery;
      }).toList(growable: false);

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return CustomScrollView(
      key: const PageStorageKey('catalog-scroll'),
      slivers: [
        SliverAppBar.large(
          pinned: true,
          title: const Text(
            'Sản phẩm',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          sliver: SliverToBoxAdapter(
            child: TextField(
              autofocus: false,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Bạn muốn mua gì?',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () => setState(() => _query = ''),
                        icon: const Icon(Icons.close_rounded),
                      ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                return ChoiceChip(
                  selected: category == _category,
                  label: Text(category),
                  onSelected: (_) => setState(() => _category = category),
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Text(
              '${items.length} sản phẩm',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ),
        if (items.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptySearch(),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverGrid.builder(
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.66,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) => ProductCard(
                product: items[index],
                store: widget.store,
              ),
            ),
          ),
      ],
    );
  }
}

class _EmptySearch extends StatelessWidget {
  const _EmptySearch();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🔎', style: TextStyle(fontSize: 56)),
            SizedBox(height: 12),
            Text(
              'Không tìm thấy sản phẩm',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 6),
            Text(
              'Thử từ khóa hoặc danh mục khác nhé.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
