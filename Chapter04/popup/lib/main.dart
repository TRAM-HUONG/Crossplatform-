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
            'Ví dụ PopupMenuButton',
            style: TextStyle(fontSize: 24),
          ),
          backgroundColor: Colors.blue,
          actions: const [
            // ThườngPopupMenuButton hay đặt trên thanh AppBar
            LanguagePopupMenu(),
          ],
        ),
        body: const PopupMenuDemoScreen(),
      ),
    );
  }
}

class LanguagePopupMenu extends StatelessWidget {
  const LanguagePopupMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.language, size: 28),
      onSelected: (String value) {
        // Xử lý khi chọn từ AppBar menu
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Đã chọn: $value')));
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'Tiếng Việt',
          child: Text('Tiếng Việt', style: TextStyle(fontSize: 18)),
        ),
        const PopupMenuItem<String>(
          value: 'English',
          child: Text('English', style: TextStyle(fontSize: 18)),
        ),
        const PopupMenuItem<String>(
          value: 'ไทย',
          child: Text('ไทย', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}

class PopupMenuDemoScreen extends StatefulWidget {
  const PopupMenuDemoScreen({super.key});

  @override
  State<PopupMenuDemoScreen> createState() => _PopupMenuDemoScreenState();
}

class _PopupMenuDemoScreenState extends State<PopupMenuDemoScreen> {
  // Biến lưu trữ giá trị ngôn ngữ được chọn
  String selectedLanguage = 'Tiếng Việt';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hiển thị biến giá trị đã chọn
            Text(
              'Ngôn ngữ hiện tại:\n$selectedLanguage',
              textAlign: TextAlign.center, // Đã sửa chữ 'c' viết thường
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // PopupMenuButton dạng nút bấm giữa màn hình (giống chính xác code trong ảnh)
            PopupMenuButton<String>(
              initialValue: selectedLanguage,
              onSelected: (String newValue) {
                setState(() {
                  selectedLanguage = newValue; // Cập nhật biến khi chọn item
                });
              },
              // Đoạn code danh sách PopupMenuItem chuẩn như hình của bạn
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'Tiếng Việt',
                  child: Text('Tiếng Việt', style: TextStyle(fontSize: 20)),
                ),
                const PopupMenuItem<String>(
                  value: 'English',
                  child: Text('English', style: TextStyle(fontSize: 20)),
                ),
                const PopupMenuItem<String>(
                  value: 'ไทย',
                  child: Text('ไทย', style: TextStyle(fontSize: 20)),
                ),
              ],
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('Chọn ngôn ngữ', style: TextStyle(fontSize: 22)),
                    Icon(Icons.arrow_drop_down, size: 28),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
