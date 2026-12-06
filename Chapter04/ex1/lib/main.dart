import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: BaiTap1()));
}

class BaiTap1 extends StatelessWidget {
  const BaiTap1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh thiếp cá nhân')),
      // 1. Thanh menu ẩn vuốt từ cạnh trái
      drawer: const Drawer(
        child: SafeArea(
          child: ListTile(leading: Icon(Icons.home), title: Text('Trang chủ')),
        ),
      ),
      // Khu vực nội dung chính
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Căn giữa màn hình
          children: [
            // 2. Ảnh đại diện tải từ internet, vuông vắn
            Image.network(
              'https://picsum.photos/200',
              width: 150,
              height: 150,
              fit: BoxFit.cover, // Lấp đầy khung hình
            ),
            const SizedBox(height: 20),

            // 3. Dòng chữ có 2 định dạng khác nhau
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 22),
                children: [
                  TextSpan(
                    text: 'Lập trình viên ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ), // In đậm, màu xanh
                  ),
                  TextSpan(
                    text: 'Flutter',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.orange,
                    ), // In nghiêng, màu cam
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 4. Nhóm 3 nút bấm chỉ chứa icon, nằm ngang, chia đều
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.phone, size: 32, color: Colors.green),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.email, size: 32, color: Colors.red),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.share, size: 32, color: Colors.blue),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
