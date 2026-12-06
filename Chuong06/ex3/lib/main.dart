import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LessonCatalogScreen(),
    ),
  );
}

class LessonCatalogScreen extends StatefulWidget {
  const LessonCatalogScreen({super.key});

  @override
  State<LessonCatalogScreen> createState() => _LessonCatalogScreenState();
}

class _LessonCatalogScreenState extends State<LessonCatalogScreen> {
  late Future<List<String>> _lessonsFuture;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _lessonsFuture = _fetchLessons();
  }

  Future<List<String>> _fetchLessons() async {
    await Future.delayed(const Duration(seconds: 2));

    // Tỉ lệ 1/4 giả lập lỗi mạng để kiểm tra nhánh snapshot.hasError
    if (Random().nextInt(4) == 0) {
      throw Exception('Mất kết nối tới máy chủ bài giảng');
    }

    return [
      'Bài 1: Giới thiệu về Flutter',
      'Bài 2: Cơ bản về Dart',
      'Bài 3: Layout và Widget cơ bản',
      'Bài 4: State Management',
      'Bài 5: Điều hướng và Form',
      'Bài 6: Futures và Async/Await',
      'Bài 7: SQLite trong Flutter',
    ];
  }

  void _reloadLessons() {
    setState(() {
      _searchQuery = '';
      _lessonsFuture = _fetchLessons();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 3: FutureBuilder & Tìm Kiếm'),
        actions: [
          IconButton(
            onPressed: _reloadLessons,
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại danh sách',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value.trim()),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Tìm bài học (vd: Async, Dart, SQLite)...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<String>>(
              future: _lessonsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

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
                            onPressed: _reloadLessons,
                            child: const Text('Thử lại'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final allLessons = snapshot.data ?? [];
                final filtered = _searchQuery.isEmpty
                    ? allLessons
                    : allLessons
                          .where(
                            (item) => item.toLowerCase().contains(
                              _searchQuery.toLowerCase(),
                            ),
                          )
                          .toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Không tìm thấy bài học phù hợp.'),
                  );
                }

                return ListView.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(filtered[index]),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
