import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ParallelDashboardScreen(),
    ),
  );
}

class DashboardSummary {
  final String studentName;
  final int unreadNotifications;
  final double attendanceScore;
  final int elapsedMs;

  DashboardSummary({
    required this.studentName,
    required this.unreadNotifications,
    required this.attendanceScore,
    required this.elapsedMs,
  });
}

class ParallelDashboardScreen extends StatefulWidget {
  const ParallelDashboardScreen({super.key});

  @override
  State<ParallelDashboardScreen> createState() =>
      _ParallelDashboardScreenState();
}

class _ParallelDashboardScreenState extends State<ParallelDashboardScreen> {
  late Future<DashboardSummary> _dashboardFuture;

  @override
  void initState() {
    super.initState();
    _dashboardFuture = _loadDashboardParallel();
  }

  Future<String> _fetchStudentName() async {
    await Future.delayed(const Duration(seconds: 2));
    return 'Nguyễn Minh Anh';
  }

  Future<int> _fetchUnreadCount() async {
    await Future.delayed(const Duration(seconds: 2));
    return 5;
  }

  Future<double> _fetchAttendance() async {
    await Future.delayed(const Duration(seconds: 2));
    return 9.5;
  }

  Future<DashboardSummary> _loadDashboardParallel() async {
    final stopwatch = Stopwatch()..start();

    // Chạy đồng thời 3 tác vụ độc lập (~2s thay vì ~6s)
    final results = await Future.wait<dynamic>([
      _fetchStudentName(),
      _fetchUnreadCount(),
      _fetchAttendance(),
    ]);

    stopwatch.stop();

    return DashboardSummary(
      studentName: results[0] as String,
      unreadNotifications: results[1] as int,
      attendanceScore: results[2] as double,
      elapsedMs: stopwatch.elapsedMilliseconds,
    );
  }

  void _refresh() {
    setState(() {
      _dashboardFuture = _loadDashboardParallel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 2: Chạy Song Song Future.wait'),
        actions: [
          IconButton(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại',
          ),
        ],
      ),
      body: FutureBuilder<DashboardSummary>(
        future: _dashboardFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Đang tải song song 3 tác vụ (mỗi tác vụ 2s)...'),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Lỗi tải dữ liệu: ${snapshot.error}'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _refresh,
                    child: const Text('Thử lại'),
                  ),
                ],
              ),
            );
          }

          final data = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Sinh viên'),
                  subtitle: Text(data.studentName),
                ),
                ListTile(
                  leading: const Icon(Icons.notifications_active),
                  title: const Text('Thông báo chưa đọc'),
                  subtitle: Text('${data.unreadNotifications} thông báo'),
                ),
                ListTile(
                  leading: const Icon(Icons.grade),
                  title: const Text('Điểm chuyên cần'),
                  subtitle: Text('${data.attendanceScore}'),
                ),
                const Divider(),
                Text(
                  'Tổng thời gian chạy song song: ${data.elapsedMs} ms '
                  '(chạy tuần tự sẽ mất ~6000 ms)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
