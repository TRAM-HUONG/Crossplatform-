import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SimpleTextFieldDemo()));

class SimpleTextFieldDemo extends StatefulWidget {
  const SimpleTextFieldDemo({super.key});

  @override
  State<SimpleTextFieldDemo> createState() => _SimpleTextFieldDemoState();
}

class _SimpleTextFieldDemoState extends State<SimpleTextFieldDemo> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose(); // Hủy controller để tránh tốn bộ nhớ
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ví dụ TextField')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Nhập họ tên',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // In ra giá trị người dùng vừa gõ
                print('Tên đã nhập: ${_controller.text}');
              },
              child: const Text('Xem kết quả'),
            ),
          ],
        ),
      ),
    );
  }
}
