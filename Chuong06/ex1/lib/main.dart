import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginProfileScreen(),
    ),
  );
}

class LoginProfileScreen extends StatefulWidget {
  const LoginProfileScreen({super.key});

  @override
  State<LoginProfileScreen> createState() => _LoginProfileScreenState();
}

class _LoginProfileScreenState extends State<LoginProfileScreen> {
  final TextEditingController _usernameController = TextEditingController(
    text: 'huong',
  );

  bool _isLoading = false;
  String? _profileInfo;
  String? _errorMessage;

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<String> _dangNhap(String ten) async {
    await Future.delayed(const Duration(seconds: 1));
    if (ten.trim().isEmpty) {
      throw Exception('Tên đăng nhập không được để trống');
    }
    if (ten.trim().toLowerCase() == 'error') {
      throw Exception('Sai thông tin xác thực máy chủ');
    }
    return 'TOKEN_${ten.trim()}';
  }

  Future<String> _layHoSo(String token) async {
    await Future.delayed(const Duration(seconds: 1));
    return 'Hồ sơ của $token\nHọ tên: Hương | Vai trò: Sinh viên Flutter';
  }

  Future<void> _xuLyDangNhapVaTaiHoSo() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _profileInfo = null;
    });

    try {
      // Chạy tuần tự: có token mới gọi lấy hồ sơ
      final token = await _dangNhap(_usernameController.text);
      final hoSo = await _layHoSo(token);

      if (!mounted) return;
      setState(() {
        _profileInfo = hoSo;
      });

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đăng nhập và tải hồ sơ thành công!')),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 1: Async/Await Tuần Tự')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Tên đăng nhập (thử "error" để test lỗi)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _xuLyDangNhapVaTaiHoSo,
              icon: const Icon(Icons.login),
              label: const Text('Đăng nhập & Tải hồ sơ'),
            ),
            const SizedBox(height: 24),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_errorMessage != null)
              Card(
                color: Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Lỗi: $_errorMessage',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              )
            else if (_profileInfo != null)
              Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _profileInfo!,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              )
            else
              const Text(
                'Nhập tên và bấm nút để bắt đầu (tổng thời gian ~2 giây).',
              ),
          ],
        ),
      ),
    );
  }
}
