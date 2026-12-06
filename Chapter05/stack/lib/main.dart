import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StackLayersClearDemo(),
    ),
  );
}

class StackLayersClearDemo extends StatelessWidget {
  const StackLayersClearDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack - Các lớp xếp chồng')),
      body: Center(
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            // Lớp 1 (dưới cùng): Khối lớn nhất
            Container(
              width: 260,
              height: 220,
              color: Colors.grey.shade300,
              padding: const EdgeInsets.all(10),
              child: const Text('Lớp 1 (Dưới)'),
            ),

            // Lớp 2 (giữa): Đè lên góc/vùng của Lớp 1
            Positioned(
              top: 45,
              left: 45,
              child: Container(
                width: 180,
                height: 140,
                color: Colors.grey.shade500,
                padding: const EdgeInsets.all(10),
                child: const Text('Lớp 2 (Đè Lớp 1)'),
              ),
            ),

            // Lớp 3 (trên cùng): Đè lên góc/vùng của Lớp 2
            Positioned(
              top: 90,
              left: 90,
              child: Container(
                width: 110,
                height: 80,
                color: Colors.grey.shade700,
                padding: const EdgeInsets.all(10),
                child: const Text(
                  'Lớp 3 (Trên cùng)',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}