import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: CourseScreen()));
}

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  // Lưu Future vào biến của State để tránh gọi lại mỗi lần build() chạy
  late Future<List<String>> _coursesFuture;

  @override
  void initState() {
    super.initState();
    _coursesFuture = _fetchCourses();
  }

  Future<List<String>> _fetchCourses() async {
    await Future.delayed(const Duration(seconds: 2));

    // Giả lập lỗi ngẫu nhiên để sinh viên thấy trạng thái snapshot.hasError
    if (Random().nextInt(4) == 0) {
      throw Exception('Không thể tải danh sách môn học');
    }

    return [
      'Bài 1: Giới thiệu về Flutter',
      'Bài 2: Cơ bản về Dart',
      'Bài 6: Futures và Async/Await',
      'Bài 7: SQLite trong Flutter',
    ];
  }

  void _reload() {
    setState(() {
      _coursesFuture = _fetchCourses();
    });
  }

  Future<void> _syncNotification() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đã làm mới trạng thái đồng bộ')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('6.4. FutureBuilder trên Flutter'),
        actions: [
          IconButton(
            onPressed: _syncNotification,
            icon: const Icon(Icons.check_circle_outline),
            tooltip: 'Kiểm tra đồng bộ',
          ),
          IconButton(
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại',
          ),
        ],
      ),
      body: FutureBuilder<List<String>>(
        future: _coursesFuture,
        builder: (context, snapshot) {
          // 1. Đang chờ kết quả từ Future
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Future hoàn tất với lỗi
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Lỗi: ${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _reload,
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            );
          }

          // 3. Future hoàn tất với dữ liệu
          final courses = snapshot.data ?? [];
          if (courses.isEmpty) {
            return const Center(child: Text('Chưa có môn học nào.'));
          }

          return ListView.builder(
            itemCount: courses.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(Icons.menu_book),
                title: Text(courses[index]),
              );
            },
          );
        },
      ),
    );
  }
}
