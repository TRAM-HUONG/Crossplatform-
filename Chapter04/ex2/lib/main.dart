import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: BaiTap2()));
}

class BaiTap2 extends StatefulWidget {
  const BaiTap2({super.key});
  @override
  State<BaiTap2> createState() => _BaiTap2State();
}

class _BaiTap2State extends State<BaiTap2> {
  // Biến lưu trữ trạng thái
  bool _isNotificationOn = true;
  double _volume = 50.0;
  int _selectedGender = 1; // 1: Nam, 2: Nữ
  bool _isSportSelected = false;
  bool _isMusicSelected = false;
  bool _isTravelSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt hệ thống')),
      body: Column(
        children: [
          // 1. Công tắc gạt bật/tắt
          SwitchListTile(
            title: const Text('Nhận thông báo'),
            value: _isNotificationOn,
            onChanged: (val) => setState(() => _isNotificationOn = val),
          ),

          // 2. Thanh kéo ngang mức âm lượng 0 - 100
          const Padding(
            padding: EdgeInsets.only(left: 16.0, top: 16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Âm lượng'),
            ),
          ),
          Slider(
            value: _volume,
            min: 0,
            max: 100,
            divisions: 100,
            label: _volume.round().toString(),
            onChanged: (val) => setState(() => _volume = val),
          ),
          const Divider(),

          // 3. Nhóm 2 lựa chọn hình tròn (Nam/Nữ)
          RadioListTile<int>(
            title: const Text('Nam'),
            value: 1,
            groupValue: _selectedGender, // doi lai
            onChanged: (val) => setState(() => _selectedGender = val!),
          ),
          RadioListTile<int>(
            title: const Text('Nữ'),
            value: 2,
            groupValue: _selectedGender,
            onChanged: (val) => setState(() => _selectedGender = val!),
          ),
          const Divider(),

          // 4. Dải các khối nhãn nằm ngang (Sở thích)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FilterChip(
                label: const Text('Thể thao'),
                selected: _isSportSelected,
                onSelected: (val) => setState(() => _isSportSelected = val),
              ),
              FilterChip(
                label: const Text('Âm nhạc'),
                selected: _isMusicSelected,
                onSelected: (val) => setState(() => _isMusicSelected = val),
              ),
              FilterChip(
                label: const Text('Du lịch'),
                selected: _isTravelSelected,
                onSelected: (val) => setState(() => _isTravelSelected = val),
              ),
            ],
          ),
        ],
      ),

      // Thanh điều hướng dưới cùng (3 mục)
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Cài đặt'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Cá nhân'),
        ],
      ),

      // 5. Nút bấm hình tròn nổi bật ở góc phải dưới
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Hiện thông báo lướt lên
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đã lưu cài đặt!'),
              duration: Duration(seconds: 2), // Tự biến mất sau 2 giây
            ),
          );
        },
        child: const Icon(Icons.save),
      ),
    );
  }
}
