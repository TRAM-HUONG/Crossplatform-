import 'package:flutter/material.dart';

class MyDialog extends StatefulWidget {
  const MyDialog({super.key});

  @override
  State<MyDialog> createState() => _MyDialogState();
}

class _MyDialogState extends State<MyDialog> {
  // Hàm hiển thị AlertDialog xác nhận xóa sản phẩm
  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          // 1. Title: Tiêu đề cảnh báo màu đỏ
          title: const Text(
            "Xác nhận xóa",
            style: TextStyle(
              color: Colors.red,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          // 2. Content: Nội dung chi tiết
          content: const Text(
            "Bạn có chắc chắn muốn xóa sản phẩm này khỏi giỏ hàng không?",
            style: TextStyle(fontSize: 18),
          ),
          // 3. Actions: Các nút bấm tương tác
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Đóng hộp thoại khi chọn Hủy
              },
              child: const Text(
                "Hủy",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Đóng hộp thoại khi chọn Xóa
              },
              child: const Text(
                "Xóa",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Giỏ Hàng",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        leading: IconButton(
          icon: const Icon(Icons.shopping_cart, size: 28),
          onPressed: () {},
        ),
      ),
      body: Center(
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          onPressed: _showDeleteDialog,
          icon: const Icon(Icons.delete, size: 26, color: Colors.white),
          label: const Text(
            "Xóa sản phẩm",
            style: TextStyle(fontSize: 50, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
