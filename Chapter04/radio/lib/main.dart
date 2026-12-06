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
          title: const Text('Ví dụ Radio', style: TextStyle(fontSize: 30)),
          backgroundColor: Colors.blue,
        ),
        body: const RadioDemoScreen(),
      ),
    );
  }
}

class RadioDemoScreen extends StatefulWidget {
  const RadioDemoScreen({super.key});

  @override
  State<RadioDemoScreen> createState() => _RadioDemoScreenState();
}

class _RadioDemoScreenState extends State<RadioDemoScreen> {
  // Biến dùng chung group
  int selectedValue = 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        children: [
          // Lựa chọn 1: Nam (value = 1)
          RadioListTile<int>(
            contentPadding: EdgeInsets.zero,
            title: const Text('Nam', style: TextStyle(fontSize: 30)),
            value: 1, // Giá trị riêng
            groupValue: selectedValue, // Group chung
            onChanged: (int? value) {
              setState(() {
                selectedValue = value!;
              });
            },
          ),

          // Lựa chọn 2: Nữ (value = 2)
          RadioListTile<int>(
            contentPadding: EdgeInsets.zero,
            title: const Text('Nữ', style: TextStyle(fontSize: 30)),
            value: 2, // Giá trị riêng
            groupValue: selectedValue, // Group chung
            onChanged: (int? value) {
              setState(() {
                selectedValue = value!;
              });
            },
          ),
        ],
      ),
    );
  }
}
