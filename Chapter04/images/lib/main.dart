// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text(
//             'Ví dụ Image.network',
//             style: TextStyle(fontSize: 50),
//           ),
//           backgroundColor: Colors.blue,
//         ),
//         body: Center(
//           child: Image.network(
//             'https://vtc.edu.vn/wp-content/uploads/2026/03/lap-trinh-da-nen-tang-1536x1024.jpg', // Tải ảnh từ đường dẫn Internet
//             width: 500,
//             height: 300,
//             fit: BoxFit.cover,
//             loadingBuilder: (context, child, loadingProgress) {
//               if (loadingProgress == null) return child;
//               return const CircularProgressIndicator();
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

// images assets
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
          title: const Text(
            'Ví dụ Image.asset',
            style: TextStyle(fontSize: 50),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Image.asset(
            'assets/danentang.png', // Tải ảnh từ thư mục dự án
            width: 500,
            height: 300,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
