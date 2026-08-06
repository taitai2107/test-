import 'package:flutter/material.dart';

import '../models/product.dart';
import '../store/shop_store.dart';
import '../utils/money.dart';

class CartPage extends StatelessWidget {
  const CartPage({required this.store, super.key});

  final ShopStore store;

  @override
  Widget build(BuildContext context) {
    if (store.cartProducts.isEmpty) {
      return const _EmptyCart();
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text(
          'Giỏ hàng',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton(onPressed: store.clearCart, child: const Text('Xóa tất cả')),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          ...store.cartProducts.map(
            (product) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CartItem(product: product, store: store),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _PriceRow('Tạm tính', formatVnd(store.subtotal)),
                  const SizedBox(height: 12),
                  _PriceRow(
                    'Phí giao hàng',
                    store.deliveryFee == 0
                        ? 'Miễn phí'
                        : formatVnd(store.deliveryFee),
                    valueColor: store.deliveryFee == 0
                        ? Theme.of(context).colorScheme.primary
                        : null,
                  ),
                  if (store.deliveryFee > 0) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        minHeight: 7,
                        value: (store.subtotal / 300000)
                            .clamp(0.0, 1.0)
                            .toDouble(),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Mua thêm ${formatVnd(300000 - store.subtotal)} để miễn phí giao hàng',
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ),
                  ],
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Divider(height: 1),
                  ),
                  _PriceRow(
                    'Tổng cộng',
                    formatVnd(store.total),
                    isTotal: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => _checkout(context),
            icon: const Icon(Icons.lock_outline_rounded, size: 19),
            label: Text('Đặt hàng · ${formatVnd(store.total)}'),
          ),
        ],
      ),
    );
  }

  Future<void> _checkout(BuildContext context) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          8,
          24,
          24 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Xác nhận đơn hàng',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 20),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(child: Icon(Icons.location_on_outlined)),
              title: Text('Địa chỉ giao hàng'),
              subtitle: Text('123 Nguyễn Huệ, Quận 1, TP.HCM'),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(child: Icon(Icons.payments_outlined)),
              title: Text('Thanh toán'),
              subtitle: Text('Thanh toán khi nhận hàng'),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('Xác nhận · ${formatVnd(store.total)}'),
            ),
          ],
        ),
      ),
    );

    if (confirmed == true && context.mounted) {
      store.clearCart();
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          icon: const Icon(Icons.check_circle_rounded, size: 52),
          title: const Text('Đặt hàng thành công!'),
          content: const Text(
            'Đơn hàng mẫu đã được ghi nhận. Chợ Xanh sẽ chuẩn bị hàng ngay.',
            textAlign: TextAlign.center,
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tiếp tục mua sắm'),
            ),
          ],
        ),
      );
    }
  }
}

class _CartItem extends StatelessWidget {
  const _CartItem({required this.product, required this.store});

  final Product product;
  final ShopStore store;

  @override
  Widget build(BuildContext context) {
    final quantity = store.quantityOf(product);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: product.color,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Text(product.emoji, style: const TextStyle(fontSize: 38)),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    product.unit,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatVnd(product.price * quantity),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => store.remove(product),
                  icon: const Icon(Icons.close_rounded, size: 19),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _QuantityButton(
                      icon: Icons.remove_rounded,
                      onPressed: () => store.decrease(product),
                    ),
                    SizedBox(
                      width: 32,
                      child: Text(
                        '$quantity',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    _QuantityButton(
                      icon: Icons.add_rounded,
                      onPressed: () => store.add(product),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 30,
      child: IconButton.filledTonal(
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.compact,
        onPressed: onPressed,
        icon: Icon(icon, size: 17),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(
    this.label,
    this.value, {
    this.isTotal = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isTotal;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 17 : 14,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500,
              color: isTotal ? null : Colors.black54,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: isTotal ? 20 : 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🧺', style: TextStyle(fontSize: 72)),
            SizedBox(height: 16),
            Text(
              'Giỏ hàng đang trống',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 7),
            Text(
              'Thêm vài món tươi ngon vào giỏ nhé!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
