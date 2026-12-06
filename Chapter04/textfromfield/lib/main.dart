import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: CompleteFormDemo()));

class CompleteFormDemo extends StatefulWidget {
  const CompleteFormDemo({super.key});

  @override
  State<CompleteFormDemo> createState() => _CompleteFormDemoState();
}

class _CompleteFormDemoState extends State<CompleteFormDemo> {
  // Key quản lý tập trung toàn bộ Form
  final _formKey = GlobalKey<FormState>();

  // Khai báo các Controller tương ứng cho từng ô nhập
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Giải phóng tất cả controller khi không sử dụng
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Đăng Ký Tài Khoản')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // Bọc toàn bộ ô nhập trong một Form
          child: Column(
            children: [
              // 1. Ô nhập Họ và Tên
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Họ và Tên',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Vui lòng nhập họ và tên!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 2. Ô nhập Email
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập Email!';
                  }
                  if (!value.contains('@')) {
                    return 'Email không đúng định dạng!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 3. Ô nhập Số điện thoại
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Số điện thoại',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập số điện thoại!';
                  }
                  if (value.length < 10) {
                    return 'Số điện thoại phải có ít nhất 10 số!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 4. Ô nhập Mật khẩu
              TextFormField(
                controller: _passwordController,
                obscureText: true, // Ẩn mật khẩu
                decoration: const InputDecoration(
                  labelText: 'Mật khẩu',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập mật khẩu!';
                  }
                  if (value.length < 6) {
                    return 'Mật khẩu phải từ 6 ký tự trở lên!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Nút SubmitForm
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    // validate() sẽ kiểm tra TẤT CẢ các TextFormField cùng lúc
                    if (_formKey.currentState!.validate()) {
                      // Nếu tất cả đều đúng điều kiện
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Xử lý đăng ký thành công!'),
                        ),
                      );
                    }
                  },
                  child: const Text('ĐĂNG KÝ', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
