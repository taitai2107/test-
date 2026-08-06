import 'package:flutter/material.dart';

import '../store/shop_store.dart';
import 'cart_page.dart';
import 'catalog_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ShopShell extends StatefulWidget {
  const ShopShell({required this.store, super.key});

  final ShopStore store;

  @override
  State<ShopShell> createState() => _ShopShellState();
}

class _ShopShellState extends State<ShopShell> {
  var _index = 0;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        final pages = <Widget>[
          HomePage(
            store: widget.store,
            openCatalog: () => setState(() => _index = 1),
            openCart: () => setState(() => _index = 2),
          ),
          CatalogPage(store: widget.store),
          CartPage(store: widget.store),
          ProfilePage(store: widget.store),
        ];

        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: IndexedStack(index: _index, children: pages),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (value) => setState(() => _index = value),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Trang chủ',
              ),
              const NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(Icons.grid_view_rounded),
                label: 'Sản phẩm',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: widget.store.itemCount > 0,
                  label: Text('${widget.store.itemCount}'),
                  child: const Icon(Icons.shopping_bag_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: widget.store.itemCount > 0,
                  label: Text('${widget.store.itemCount}'),
                  child: const Icon(Icons.shopping_bag_rounded),
                ),
                label: 'Giỏ hàng',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Cá nhân',
              ),
            ],
          ),
        );
      },
    );
  }
}
