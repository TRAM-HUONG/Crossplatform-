import 'package:flutter/material.dart'; // Nhập thư viện giao diện Material Design

void main() => runApp(
  // MaterialApp là widget gốc, thiết lập các cấu hình hệ thống cho app
  const MaterialApp(
    debugShowCheckedModeBanner: false, // Tắt biểu tượng "Debug" ở góc màn hình
    home: MyApp(), // Chỉ định màn hình chính khi app khởi động
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // Scaffold   là widget dùng để tạo ra một màn hình cơ bản trong ứng dụng Flutter
    return Scaffold(
      // AppBar - thanh tiêu đề của màn hình
      appBar: AppBar(
        title: const Text('Ứng dụng Flutter', style: TextStyle(fontSize: 28)),
      ),

      // Drawer - thanh trượt hiển thị các tính năng phụ
      drawer: const Drawer(
        child: Center(child: Text('Menu', style: TextStyle(fontSize: 28))),
      ),

      // Body - phần hiển thị nội dung chính của màn hình
      body: const Center(
        // Text là widget dùng để hiển thị chuỗi ký tự ra màn hình
        child: Text('Lập trình Flutter', style: TextStyle(fontSize: 28)),
      ),

      // BottomNavigationBar - thanh điều hướng phía dưới màn hình
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 20,
        unselectedFontSize: 20,
        iconSize: 32,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Cá nhân'),
        ],
      ),
    );
  }
}
