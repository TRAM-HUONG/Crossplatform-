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
//           title: const Text('Ví dụ Chips', style: TextStyle(fontSize: 24)),
//           backgroundColor: Colors.blue,
//         ),
//         body: const ChipsDemoScreen(),
//       ),
//     );
//   }
// }

// class ChipsDemoScreen extends StatefulWidget {
//   const ChipsDemoScreen({super.key});

//   @override
//   State<ChipsDemoScreen> createState() => _ChipsDemoScreenState();
// }

// class _ChipsDemoScreenState extends State<ChipsDemoScreen> {
//   bool isTagVisible = true;
//   int selectedGender = 0; // 0: Nam, 1: Nữ
//   bool isFreeShipping = false;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 1. InputChip: Có nút (X) để xóa
//           if (isTagVisible)
//             InputChip(
//               avatar: const Icon(Icons.label, size: 20),
//               label: const Text('InputChip ', style: TextStyle(fontSize: 20)),
//               onDeleted: () {
//                 setState(() {
//                   isTagVisible = false;
//                 });
//               },
//             ),
//           const SizedBox(height: 20),

//           // 2. ChoiceChip: CHỈ ĐỔI MÀU NỀN
//           Row(
//             children: [
//               ChoiceChip(
//                 showCheckmark: false,
//                 label: const Text(
//                   'ChoiceChip: Nam',
//                   style: TextStyle(fontSize: 20),
//                 ),
//                 selected: selectedGender == 0,
//                 selectedColor: Colors.blue.shade200,
//                 onSelected: (bool selected) {
//                   setState(() {
//                     selectedGender = 0;
//                   });
//                 },
//               ),
//               const SizedBox(width: 10),
//               ChoiceChip(
//                 showCheckmark: false,
//                 label: const Text(
//                   'ChoiceChip: Nữ',
//                   style: TextStyle(fontSize: 20),
//                 ),
//                 selected: selectedGender == 1,
//                 selectedColor: Colors.pink.shade200,
//                 onSelected: (bool selected) {
//                   setState(() {
//                     selectedGender = 1;
//                   });
//                 },
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),

//           // 3. FilterChip
//           FilterChip(
//             showCheckmark: true, // Hiển thị dấu tích ✔ rõ ràng
//             label: const Text(
//               'FilterChip: Miễn phí giao hàng',
//               style: TextStyle(fontSize: 20),
//             ),
//             selected: isFreeShipping,
//             selectedColor: Colors.green.shade200,
//             onSelected: (bool selected) {
//               setState(() {
//                 isFreeShipping = selected;
//               });
//             },
//           ),
//           const SizedBox(height: 20),

//           // 4. ActionChip
//           ActionChip(
//             avatar: const Icon(
//               Icons.touch_app,
//               size: 22,
//               color: Colors.deepOrange,
//             ),
//             label: const Text('ActionChip ', style: TextStyle(fontSize: 20)),
//             onPressed: () {},
//           ),
//         ],
//       ),
//     );
//   }
// }

//switch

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
          title: const Text('Ví dụ Switch', style: TextStyle(fontSize: 30)),
          backgroundColor: Colors.blue,
        ),
        body: const SwitchDemoScreen(),
      ),
    );
  }
}

class SwitchDemoScreen extends StatefulWidget {
  const SwitchDemoScreen({super.key});

  @override
  State<SwitchDemoScreen> createState() => _SwitchDemoScreenState();
}

class _SwitchDemoScreenState extends State<SwitchDemoScreen> {
  // Biến lưu trạng thái bật/tắt của Switch
  bool _isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          // Dùng SwitchListTile kết hợp chữ và công tắc trên cùng 1 dòng
          SwitchListTile(
            title: const Text('Bật thông báo', style: TextStyle(fontSize: 24)),
            value: _isSwitched,
            onChanged: (bool value) {
              setState(() {
                _isSwitched = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
