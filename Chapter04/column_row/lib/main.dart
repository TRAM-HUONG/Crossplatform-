import 'package:flutter/material.dart';

void main() =>
    runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ví Dụ Column và Row')),

      // Column: Sắp xếp các phần tử con theo chiều dọc (từ trên xuống)
      body: Column(
        mainAxisAlignment:
            MainAxisAlignment.start, // Đẩy tất cả con lên đầu màn hình
        crossAxisAlignment:
            CrossAxisAlignment.stretch, // Kéo giãn chiều ngang tối đa
        mainAxisSize: MainAxisSize.max, // Chiếm toàn bộ chiều cao màn hình

        children: <Widget>[
          // Khối 1: Màu đỏ
          Container(color: Colors.red, height: 100),

          // Khối 2: Màu xanh lá
          Container(color: Colors.green, height: 100),

          // Khối 3: Mùa xanh dương (chứa thêm một Row bên trong)
          Container(
            color: Colors.blue,
            height: 100,

            // Row: Sắp xếp các phần tử con theo chiều ngang (từ trái sang phải)
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly, // Chia đều khoảng cách ngang
              crossAxisAlignment: CrossAxisAlignment
                  .center, // Căn giữa theo chiều dọc trong khối xanh

              children: <Widget>[
                // Các khối vuông nhỏ bên trong Row
                Container(color: Colors.yellow, width: 50, height: 50),
                Container(color: Colors.orange, width: 50, height: 50),
                Container(color: Colors.purple, width: 50, height: 50),
                Container(color: Colors.brown, width: 50, height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
