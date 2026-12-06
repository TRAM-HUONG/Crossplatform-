import 'package:flutter/material.dart';

class MenuItem {
  final IconData leading;
  final String title;
  final IconData trailing;

  const MenuItem({
    required this.leading,
    required this.title,
    required this.trailing,
  });
}
class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MenuItem> items = const [
      MenuItem(
        leading: Icons.person,
        title: 'Tài khoản cá nhân',
        trailing: Icons.chevron_right,
      ),
      MenuItem(
        leading: Icons.notifications,
        title: 'Thông báo',
        trailing: Icons.chevron_right,
      ),
      MenuItem(
        leading: Icons.lock,
        title: 'Bảo mật',
        trailing: Icons.chevron_right,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Ví dụ ListView')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: Icon(item.leading),
            title: Text(item.title),
            trailing: Icon(item.trailing),
          );
        },
      ),
    );
  }
}