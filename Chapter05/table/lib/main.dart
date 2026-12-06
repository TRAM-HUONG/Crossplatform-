import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: StudentTableDemo(),
  ),
);

class StudentTableDemo extends StatelessWidget {
  const StudentTableDemo({super.key});

  // Styles chữ dùng chung cho gọn code và dễ điều chỉnh
  static const TextStyle headerStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle contentStyle = TextStyle(fontSize: 18);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bảng Điểm - Table Demo',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Table(
          border: TableBorder.all(),
          columnWidths: const {
            0: FixedColumnWidth(60),
            1: FlexColumnWidth(),
            2: FixedColumnWidth(90),
          },
          children: const [
            TableRow(children: [Text('STT'), Text('Họ và Tên'), Text('Điểm')]),
            TableRow(children: [Text('1'), Text('Nguyễn Văn A'), Text('8.5')]),
          ],
        ),
      ),
    );
  }
}
