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
  String _roomType = 'Phòng Đơn';
  int _gender = 1; // 1: Nam, 2: Nữ

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đặt phòng khách sạn')),
      // 1. Cho phép vuốt cuộn toàn màn hình
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- NỬA TRÊN: BIỂU MẪU NHẬP LIỆU ---
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Họ tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => (value == null || value.isEmpty)
                        ? 'Không được để trống họ tên'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Số điện thoại',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => (value == null || value.isEmpty)
                        ? 'Không được để trống số điện thoại'
                        : null,
                  ),
                  const SizedBox(height: 16),

                  // Menu thả xuống
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Loại phòng',
                      border: OutlineInputBorder(),
                    ),
                    value: _roomType,
                    items: ['Phòng Đơn', 'Phòng Đôi', 'Phòng VIP'].map((type) {
                      return DropdownMenuItem(value: type, child: Text(type));
                    }).toList(),
                    onChanged: (val) => setState(() => _roomType = val!),
                  ),
                  const SizedBox(height: 16),

                  // Nhóm chọn giới tính (Radio)
                  Row(
                    children: [
                      const Text(
                        'Giới tính:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Radio<int>(
                        value: 1,
                        groupValue: _gender,
                        onChanged: (val) => setState(() => _gender = val!),
                      ),
                      const Text('Nam'),
                      const SizedBox(width: 20),
                      Radio<int>(
                        value: 2,
                        groupValue: _gender,
                        onChanged: (val) => setState(() => _gender = val!),
                      ),
                      const Text('Nữ'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Nút xác nhận to
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Xác nhận đặt phòng!'),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text(
                        'XÁC NHẬN',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- NỬA DƯỚI: BẢNG GIÁ THAM KHẢO (TABLE) ---
            const Text(
              'Bảng giá phòng tham khảo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Table(
              // Kẻ viền cho bảng
              border: TableBorder.all(color: Colors.grey, width: 1.5),
              // Đặt độ rộng cột (Cột 1 nhỏ, Cột 2 & 3 chia đều)
              columnWidths: const {
                0: FixedColumnWidth(50),
                1: FlexColumnWidth(),
                2: FlexColumnWidth(),
              },
              // Căn giữa ô theo chiều dọc
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                // Hàng 1: Hàng Tiêu đề (Đổ nền màu xanh nhạt)
                TableRow(
                  decoration: BoxDecoration(color: Colors.blue.shade100),
                  children: const [
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        'STT',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        'Loại phòng',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        'Mức giá',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                // Các hàng dữ liệu (Căn giữa chữ)
                const TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('1', textAlign: TextAlign.center),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Phòng Đơn', textAlign: TextAlign.center),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('500.000đ', textAlign: TextAlign.center),
                    ),
                  ],
                ),
                const TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('2', textAlign: TextAlign.center),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Phòng Đôi', textAlign: TextAlign.center),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('800.000đ', textAlign: TextAlign.center),
                    ),
                  ],
                ),
                const TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('3', textAlign: TextAlign.center),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Phòng VIP', textAlign: TextAlign.center),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('1.500.000đ', textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
