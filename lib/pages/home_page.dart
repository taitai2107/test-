import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../store/shop_store.dart';
import '../utils/money.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    required this.store,
    required this.openCatalog,
    required this.openCart,
    super.key,
  });

  final ShopStore store;
  final VoidCallback openCatalog;
  final VoidCallback openCart;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: const PageStorageKey('home-scroll'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          sliver: SliverList.list(
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: const Text('🛒', style: TextStyle(fontSize: 23)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chào buổi sáng!',
                          style: TextStyle(color: Colors.black54, fontSize: 13),
                        ),
                        Text(
                          'Chợ Xanh',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: () {},
                    icon: const Badge(
                      smallSize: 8,
                      child: Icon(Icons.notifications_none_rounded),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              TextField(
                readOnly: true,
                onTap: openCatalog,
                decoration: const InputDecoration(
                  hintText: 'Tìm rau, thịt, sữa...',
                  prefixIcon: Icon(Icons.search_rounded),
                  suffixIcon: Icon(Icons.tune_rounded),
                ),
              ),
              const SizedBox(height: 18),
              _PromoBanner(openCatalog: openCatalog),
              const SizedBox(height: 24),
              _SectionHeader(title: 'Danh mục', onPressed: openCatalog),
              const SizedBox(height: 12),
              SizedBox(
                height: 88,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _CategoryItem('🥬', 'Rau củ', Color(0xFFDDF3E4)),
                    _CategoryItem('🍎', 'Trái cây', Color(0xFFFFE5DD)),
                    _CategoryItem('🥩', 'Thịt cá', Color(0xFFFFDFDC)),
                    _CategoryItem('🥛', 'Sữa & trứng', Color(0xFFDCEBFA)),
                    _CategoryItem('🥤', 'Đồ uống', Color(0xFFE8E0F5)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _SectionHeader(title: 'Giá tốt hôm nay', onPressed: openCatalog),
              const SizedBox(height: 12),
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          sliver: SliverGrid.builder(
            itemCount: products.take(4).length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.66,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) => ProductCard(
              product: products[index],
              store: store,
            ),
          ),
        ),
        if (store.itemCount > 0)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverToBoxAdapter(
              child: FilledButton.icon(
                onPressed: openCart,
                icon: const Icon(Icons.shopping_bag_outlined),
                label: Text(
                  'Xem giỏ hàng (${store.itemCount}) · ${formatVnd(store.total)}',
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner({required this.openCatalog});

  final VoidCallback openCatalog;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A7250), Color(0xFF35A477)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'TƯƠI MỖI NGÀY',
                  style: TextStyle(
                    color: Color(0xFFB8F1D8),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Giảm đến 30%\nrau củ quả',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 36,
                  child: FilledButton(
                    onPressed: openCatalog,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0A7250),
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: const Text('Mua ngay'),
                  ),
                ),
              ],
            ),
          ),
          const Expanded(
            flex: 2,
            child: FittedBox(child: Text('🥑')),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onPressed});

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
          ),
        ),
        TextButton(onPressed: onPressed, child: const Text('Xem tất cả')),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem(this.emoji, this.label, this.color);

  final String emoji;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: SizedBox(
        width: 62,
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(emoji, style: const TextStyle(fontSize: 27)),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
