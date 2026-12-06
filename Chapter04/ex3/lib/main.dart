import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: BaiTap3()));
}

class BaiTap3 extends StatefulWidget {
  const BaiTap3({super.key});
  @override
  State<BaiTap3> createState() => _BaiTap3State();
}

class _BaiTap3State extends State<BaiTap3> {
  final _formKey = GlobalKey<FormState>();
  String _selectedLang = 'Tiếng Việt';
  bool _isAgreed = false;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // Hàm gọi Hộp thoại chọn ngày
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  // Hàm gọi Hộp thoại chọn giờ
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng ký sự kiện'),
        actions: [
          // Nút biểu tượng xổ xuống chọn ngôn ngữ
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (val) => setState(() => _selectedLang = val),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Tiếng Việt',
                child: Text('Tiếng Việt'),
              ),
              const PopupMenuItem(value: 'English', child: Text('English')),
            ],
          ),
        ],
      ),
      // Dùng SingleChildScrollView để tránh lỗi tràn màn hình khi bật bàn phím ảo
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // Gắn key để bắt lỗi (validate)
          child: Column(
            children: [
              // 1. Ô nhập Họ Tên
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Họ tên',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    (val == null || val.isEmpty) ? 'Không được để trống' : null,
              ),
              const SizedBox(height: 16),

              // 1. Ô nhập Email (Kiểm tra chứa @)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Không được để trống';
                  if (!val.contains('@')) return 'Email phải chứa ký tự "@"';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 1. Ô nhập Số điện thoại (Kiểm tra đủ 10 số)
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Số điện thoại',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Không được để trống';
                  if (val.length != 10) return 'Phải nhập đủ 10 số';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 2. Ô nhập mật khẩu (ẩn ký tự)
              TextFormField(
                obscureText: true, // Biến đổi ký tự thành dấu chấm
                decoration: const InputDecoration(
                  labelText: 'Mật khẩu',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    (val == null || val.isEmpty) ? 'Không được để trống' : null,
              ),
              const SizedBox(height: 16),

              // 3. Hai nút bấm viền ngang nhau (Chọn ngày, Chọn giờ)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_month),
                    label: Text(
                      _selectedDate == null
                          ? 'Chọn ngày'
                          : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.access_time),
                    label: Text(
                      _selectedTime == null
                          ? 'Chọn giờ'
                          : _selectedTime!.format(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 4. Ô vuông tích chọn đồng ý điều khoản
              CheckboxListTile(
                title: const Text('Tôi đồng ý với các điều khoản'),
                value: _isAgreed,
                controlAffinity: ListTileControlAffinity
                    .leading, // Đưa ô vuông lên trước chữ
                onChanged: (val) => setState(() => _isAgreed = val!),
              ),
              const SizedBox(height: 24),

              // 5. Nút bấm kích thước lớn dưới cùng
              SizedBox(
                width: double.infinity, // Nút rộng tràn màn hình
                height: 55,
                child: FilledButton(
                  onPressed: () {
                    // Kiểm tra tất cả các trường đã hợp lệ và checkbox đã được tích
                    if (_formKey.currentState!.validate() && _isAgreed) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đăng ký thành công!')),
                      );
                    } else if (!_isAgreed) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Vui lòng đồng ý điều khoản!'),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'GỬI ĐĂNG KÝ',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
