import 'package:flutter/foundation.dart';

import '../data/catalog.dart';
import '../models/product.dart';

class ShopStore extends ChangeNotifier {
  final Map<String, int> _cart = <String, int>{};
  final Set<String> _favorites = <String>{};

  Map<String, int> get cart => Map.unmodifiable(_cart);
  Set<String> get favorites => Set.unmodifiable(_favorites);

  int quantityOf(Product product) => _cart[product.id] ?? 0;
  bool isFavorite(Product product) => _favorites.contains(product.id);

  int get itemCount =>
      _cart.values.fold(0, (total, quantity) => total + quantity);

  int get subtotal => _cart.entries.fold(0, (total, entry) {
        final product = products.firstWhere((item) => item.id == entry.key);
        return total + product.price * entry.value;
      });

  int get deliveryFee => _cart.isEmpty || subtotal >= 300000 ? 0 : 20000;
  int get total => subtotal + deliveryFee;

  List<Product> get cartProducts => products
      .where((product) => (_cart[product.id] ?? 0) > 0)
      .toList(growable: false);

  void add(Product product) {
    _cart.update(product.id, (value) => value + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void decrease(Product product) {
    final quantity = _cart[product.id] ?? 0;
    if (quantity <= 1) {
      _cart.remove(product.id);
    } else {
      _cart[product.id] = quantity - 1;
    }
    notifyListeners();
  }

  void remove(Product product) {
    _cart.remove(product.id);
    notifyListeners();
  }

  void toggleFavorite(Product product) {
    if (!_favorites.add(product.id)) {
      _favorites.remove(product.id);
    }
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
