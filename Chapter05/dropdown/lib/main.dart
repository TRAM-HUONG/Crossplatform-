import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: DropdownDemo()),
);

class DropdownDemo extends StatefulWidget {
  const DropdownDemo({super.key});

  @override
  State<DropdownDemo> createState() => _DropdownDemoState();
}

class _DropdownDemoState extends State<DropdownDemo> {
  // Danh sách các tùy chọn
  final List<String> _cities = [
    'Hà Nội',
    'TP. Hồ Chí Minh',
    'Đà Nẵng',
    'Cần Thơ',
  ];

  // Biến lưu giá trị đang chọn
  String? _selectedCity = 'TP. Hồ Chí Minh';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DropdownButton Demo',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blueAccent, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),

            // --- THÀNH PHẦN CHÍNH DROPDOWNBUTTON ---
            child: DropdownButton<String>(
              value: _selectedCity, // Giá trị hiện tại
              isExpanded: true, // Co giãn vừa với khung
              underline: const SizedBox(), // Xóa đường gạch chân mặc định
              icon: const Icon(Icons.arrow_drop_down, size: 36),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black,
              ), // Chữ lớn
              // Tạo danh sách các DropdownMenuItem từ mảng dữ liệu
              items: _cities.map((String city) {
                return DropdownMenuItem<String>(value: city, child: Text(city));
              }).toList(),

              // Hàm bắt sự kiện khi chọn mục mới
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCity = newValue; // Cập nhật trạng thái mới
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
