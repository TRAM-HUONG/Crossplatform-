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
          title: const Text('Ví dụ Slider', style: TextStyle(fontSize: 30)),
          backgroundColor: Colors.blue,
        ),
        body: const SliderDemoScreen(),
      ),
    );
  }
}

class SliderDemoScreen extends StatefulWidget {
  const SliderDemoScreen({super.key});

  @override
  State<SliderDemoScreen> createState() => _SliderDemoScreenState();
}

class _SliderDemoScreenState extends State<SliderDemoScreen> {
  // Khai báo biến lưu giá trị hiện tại của Slider
  double _currentValue = 20;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Hiển thị con số giá trị hiện tại
          Text(
            'Giá trị: ${_currentValue.round()}',
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Widget Slider chính xác theo hình ảnh
          Slider(
            value: _currentValue,
            min: 0,
            max: 100,
            divisions: 100,
            label: _currentValue.round().toString(),
            onChanged: (double newValue) {
              setState(() {
                _currentValue = newValue;
              });
            },
          ),
        ],
      ),
    );
  }
}
