import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Ví dụ Icon', style: TextStyle(fontSize: 50)),
          backgroundColor: Colors.blue,
        ),
        body: const Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon Trang chủ màu xanh
              Icon(Icons.home, size: 150, color: Colors.blue),
              SizedBox(width: 20),
              // Icon Tìm kiếm màu cam
              Icon(Icons.search, size: 150, color: Colors.orange),
            ],
          ),
        ),
      ),
    );
  }
}
