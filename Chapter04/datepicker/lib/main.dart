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
          title: const Text('Ví dụ DatePicker', style: TextStyle(fontSize: 24)),
          backgroundColor: Colors.blue,
        ),
        body: const DatePickerDemoScreen(),
      ),
    );
  }
}

class DatePickerDemoScreen extends StatefulWidget {
  const DatePickerDemoScreen({super.key});

  @override
  State<DatePickerDemoScreen> createState() => _DatePickerDemoScreenState();
}

class _DatePickerDemoScreenState extends State<DatePickerDemoScreen> {
  // Biến lưu trữ ngày trả về
  DateTime? selectedDate;

  // Hàm mở DatePicker và hứng biến trả về
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialEntryMode: DatePickerEntryMode.calendarOnly, // Hiện lịch chọn
      initialDate: DateTime.now(), // Ngày hiển thị mặc định
      firstDate: DateTime(2020), // Giới hạn năm nhỏ nhất
      lastDate: DateTime(2030), // Giới hạn năm lớn nhất
    );

    // Kiểm tra nếu người dùng chọn ngày (không bấm Cancel)
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked; // Lưu giá trị trả về vào biến
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hiển thị ngày đã chọn (biến trả về)
            Text(
              selectedDate == null
                  ? 'Chưa chọn ngày nào'
                  : 'Ngày đã chọn: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Nút bấm mở lịch
            ElevatedButton.icon(
              onPressed: () => _selectDate(context),
              icon: const Icon(Icons.calendar_month, size: 28),
              label: const Text(
                'Mở DatePicker',
                style: TextStyle(fontSize: 22),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
