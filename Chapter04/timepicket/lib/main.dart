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
          title: const Text('Ví dụ TimePicker', style: TextStyle(fontSize: 24)),
          backgroundColor: Colors.blue,
        ),
        body: const TimePickerDemoScreen(),
      ),
    );
  }
}

class TimePickerDemoScreen extends StatefulWidget {
  const TimePickerDemoScreen({super.key});

  @override
  State<TimePickerDemoScreen> createState() => _TimePickerDemoScreenState();
}

class _TimePickerDemoScreenState extends State<TimePickerDemoScreen> {
  // Biến lưu trữ thời gian trả về (Giờ và Phút)
  TimeOfDay? selectedTime;

  // Hàm mở TimePicker và hứng biến trả về
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(), // Giờ hiển thị mặc định khi mở
      builder: (BuildContext context, Widget? child) {
        // Cấu hình định dạng 24h hoặc 12h theo thiết bị
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    // Kiểm tra nếu người dùng đã chọn giờ (không bấm Cancel)
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked; // Lưu giá trị trả về vào biến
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
            // Hiển thị thời gian đã chọn (biến trả về)
            Text(
              selectedTime == null
                  ? 'Chưa chọn giờ nào'
                  : 'Thời gian đã chọn: ${selectedTime!.format(context)}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Nút bấm mở bảng chọn giờ
            ElevatedButton.icon(
              onPressed: () => _selectTime(context),
              icon: const Icon(Icons.access_time, size: 28),
              label: const Text(
                'Mở TimePicker',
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
