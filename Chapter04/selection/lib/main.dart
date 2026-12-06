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
          title: const Text(
            'Ví dụ CheckboxListTile',
            style: TextStyle(fontSize: 30),
          ),
          backgroundColor: Colors.blue,
        ),
        body: const CheckboxListTileDemo(),
      ),
    );
  }
}

class CheckboxListTileDemo extends StatefulWidget {
  const CheckboxListTileDemo({super.key});

  @override
  State<CheckboxListTileDemo> createState() => _CheckboxListTileDemoState();
}

class _CheckboxListTileDemoState extends State<CheckboxListTileDemo> {
  // Biến lưu trạng thái ô tích
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Widget kết hợp ô tích và chữ trong 1 dòng
          CheckboxListTile(
            title: const Text(
              'Ghi nhớ mật khẩu',
              style: TextStyle(fontSize: 30),
            ), // Chữ đi kèm
            value: isChecked,
            controlAffinity:
                ListTileControlAffinity.leading, // Đặt ô tích ở phía trước chữ
            onChanged: (bool? value) {
              setState(() {
                isChecked = value!; // Cập nhật lại trạng thái ô tích
              });
            },
          ),
        ],
      ),
    );
  }
}
