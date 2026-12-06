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
      home: const ButtonListScreen(),
    );
  }
}

class ButtonListScreen extends StatefulWidget {
  const ButtonListScreen({super.key});

  @override
  State<ButtonListScreen> createState() => _ButtonListScreenState();
}

class _ButtonListScreenState extends State<ButtonListScreen> {
  // Biến lưu lựa chọn cho SegmentedButton
  Set<int> selectedSegment = {1};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh Sách Các Loại Button'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              // 1. TextButton
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.touch_app, size: 36), // Icon lớn
                label: const Text(
                  '1. TextButton',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),

              // 2. ElevatedButton
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.upload, size: 36), // Icon lớn
                label: const Text(
                  '2. ElevatedButton',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),

              // 3. FilledButton
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 36), // Icon lớn
                label: const Text(
                  '3. FilledButton',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),

              // 4. OutlinedButton
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit, size: 36), // Icon lớn
                label: const Text(
                  '4. OutlinedButton',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),

              // 5. IconButton
              IconButton(
                icon: const Icon(Icons.favorite),
                color: Colors.red,
                iconSize: 50, // Chỉnh icon siêu lớn
                onPressed: () {},
              ),
              const SizedBox(height: 16),

              // 6. SegmentedButton
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(
                    value: 1,
                    label: Text('Mục 1'),
                    icon: Icon(Icons.looks_one, size: 32), // Icon lớn
                  ),
                  ButtonSegment(
                    value: 2,
                    label: Text('Mục 2'),
                    icon: Icon(Icons.looks_two, size: 32), // Icon lớn
                  ),
                ],
                selected: selectedSegment,
                onSelectionChanged: (newSelection) {
                  setState(() {
                    selectedSegment = newSelection;
                  });
                },
              ),
            ],
          ),
        ),
      ),

      // 7. FloatingActionButton (FAB)
      floatingActionButton: FloatingActionButton.large(
        // Phiên bản Large của FAB
        onPressed: () {},
        tooltip: 'Nút tròn nổi',
        child: const Icon(Icons.add, size: 40), // Icon to
      ),
    );
  }
}
