import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: GridViewDemo()),
  );
}

class Product {
  final String name;
  final String price;
  final IconData icon;

  const Product({required this.name, required this.price, required this.icon});
}

class GridViewDemo extends StatelessWidget {
  const GridViewDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = const [
      Product(
        name: 'Điện thoại',
        price: '15.000.000đ',
        icon: Icons.phone_android,
      ),
      Product(name: 'Laptop', price: '25.000.000đ', icon: Icons.laptop),
      Product(name: 'Tai nghe', price: '2.500.000đ', icon: Icons.headphones),
      Product(name: 'Đồng hồ', price: '5.000.000đ', icon: Icons.watch),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Ví dụ GridView')),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 36),
                const SizedBox(height: 8),
                Text(item.name),
                Text(item.price),
              ],
            ),
          );
        },
      ),
    );
  }
}
