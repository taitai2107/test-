import 'package:flutter/material.dart';

import '../models/product.dart';
import '../store/shop_store.dart';
import '../utils/money.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({
    required this.product,
    required this.store,
    super.key,
  });

  final Product product;
  final ShopStore store;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final quantity = store.quantityOf(product);
        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () => store.toggleFavorite(product),
                icon: Icon(
                  store.isFavorite(product)
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: store.isFavorite(product)
                      ? const Color(0xFFE4473F)
                      : null,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),
            children: [
              AspectRatio(
                aspectRatio: 1.25,
                child: Container(
                  decoration: BoxDecoration(
                    color: product.color,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  alignment: Alignment.center,
                  child: Text(product.emoji, style: const TextStyle(fontSize: 116)),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      child: Text(
                        product.category,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.star_rounded, color: Color(0xFFFFB020), size: 20),
                  Text(
                    ' ${product.rating}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                product.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 28,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 6),
              Text(product.unit, style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    formatVnd(product.price),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w900,
                      fontSize: 25,
                    ),
                  ),
                  if (product.oldPrice case final oldPrice?) ...[
                    const SizedBox(width: 10),
                    Text(
                      formatVnd(oldPrice),
                      style: const TextStyle(
                        color: Colors.black38,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Thông tin sản phẩm',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                product.description,
                style: const TextStyle(color: Colors.black54, height: 1.55),
              ),
              const SizedBox(height: 20),
              const _InfoRow(Icons.eco_outlined, 'Nguồn gốc rõ ràng'),
              const _InfoRow(Icons.verified_outlined, 'Kiểm định chất lượng'),
              const _InfoRow(Icons.local_shipping_outlined, 'Giao nhanh trong 2 giờ'),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
              child: quantity == 0
                  ? FilledButton.icon(
                      onPressed: () => store.add(product),
                      icon: const Icon(Icons.add_shopping_cart_rounded),
                      label: Text('Thêm vào giỏ · ${formatVnd(product.price)}'),
                    )
                  : Row(
                      children: [
                        IconButton.filledTonal(
                          onPressed: () => store.decrease(product),
                          icon: const Icon(Icons.remove_rounded),
                        ),
                        SizedBox(
                          width: 46,
                          child: Text(
                            '$quantity',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        IconButton.filledTonal(
                          onPressed: () => store.add(product),
                          icon: const Icon(Icons.add_rounded),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'Đã thêm · ${formatVnd(product.price * quantity)}',
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
