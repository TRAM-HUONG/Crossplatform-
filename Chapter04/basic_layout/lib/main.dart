import 'package:flutter/material.dart';

void main() =>
    runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ví dụ cơ bản Container')),
      // Container giúp tùy chỉnh kích thước, màu sắc, lề và nội dung
      body: Container(
        // 1. Kích thước cố định của Container
        width: 200,
        height: 100,

        // 2. Vị trí căn chỉnh của widget con bên trong
        alignment: Alignment.center,
        // 3. Margin: Khoảng cách lề bên ngoài (cách viền màn hình hoặc widget khác)
        margin: const EdgeInsets.all(16.0),
        // 4. Padding: Khoảng cách lề bên trong (giữa viền Container và chữ)
        padding: const EdgeInsets.all(12.0),
        // 5. Decoration: Trang trí màu nền, viền và bo góc
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(8.0),
        ),

        // 6. Child: Widget con nằm lọt lòng bên trong Container
        child: const Text(
          'Xin chào Flutter!',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
