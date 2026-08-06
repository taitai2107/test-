import 'package:flutter/material.dart';

import '../store/shop_store.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({required this.store, super.key});

  final ShopStore store;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const PageStorageKey('profile-scroll'),
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 28),
      children: [
        const Text(
          'Tài khoản',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 28),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Anh Nguyễn',
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
                      ),
                      SizedBox(height: 3),
                      Text(
                        '090 123 4567',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Mua sắm',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              _MenuTile(
                icon: Icons.receipt_long_outlined,
                label: 'Đơn hàng của tôi',
                onTap: () => _comingSoon(context),
              ),
              const Divider(height: 1, indent: 58),
              _MenuTile(
                icon: Icons.favorite_border_rounded,
                label: 'Sản phẩm yêu thích',
                trailing: '${store.favorites.length}',
                onTap: () => _comingSoon(context),
              ),
              const Divider(height: 1, indent: 58),
              _MenuTile(
                icon: Icons.location_on_outlined,
                label: 'Địa chỉ nhận hàng',
                onTap: () => _comingSoon(context),
              ),
              const Divider(height: 1, indent: 58),
              _MenuTile(
                icon: Icons.local_offer_outlined,
                label: 'Kho ưu đãi',
                onTap: () => _comingSoon(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Cài đặt',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              _MenuTile(
                icon: Icons.notifications_outlined,
                label: 'Thông báo',
                onTap: () => _comingSoon(context),
              ),
              const Divider(height: 1, indent: 58),
              _MenuTile(
                icon: Icons.help_outline_rounded,
                label: 'Trợ giúp & hỗ trợ',
                onTap: () => _comingSoon(context),
              ),
              const Divider(height: 1, indent: 58),
              _MenuTile(
                icon: Icons.info_outline_rounded,
                label: 'Về Chợ Xanh',
                trailing: 'v1.0.0',
                onTap: () => _comingSoon(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Tính năng sẽ có trong phiên bản tiếp theo.')),
      );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing case final value?) ...[
            Text(value, style: const TextStyle(color: Colors.black45)),
            const SizedBox(width: 5),
          ],
          const Icon(Icons.chevron_right_rounded, color: Colors.black38),
        ],
      ),
    );
  }
}
