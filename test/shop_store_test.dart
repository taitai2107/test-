import 'package:cho_xanh/data/catalog.dart';
import 'package:cho_xanh/store/shop_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ShopStore', () {
    test('adds and decreases product quantity', () {
      final store = ShopStore();
      final product = products.first;

      store.add(product);
      store.add(product);
      expect(store.quantityOf(product), 2);
      expect(store.itemCount, 2);

      store.decrease(product);
      expect(store.quantityOf(product), 1);
    });

    test('calculates delivery fee and total', () {
      final store = ShopStore();
      final product = products.first;

      store.add(product);
      expect(store.deliveryFee, 20000);
      expect(store.total, product.price + 20000);

      store.clearCart();
      expect(store.total, 0);
    });

    test('toggles favorite product', () {
      final store = ShopStore();
      final product = products.first;

      store.toggleFavorite(product);
      expect(store.isFavorite(product), isTrue);
      store.toggleFavorite(product);
      expect(store.isFavorite(product), isFalse);
    });
  });
}
