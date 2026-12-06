//

//rick  text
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
          title: const Text('Ví dụ RichText ', style: TextStyle(fontSize: 50)),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(fontSize: 30, color: Colors.black),
              children: [
                const TextSpan(text: 'Lập trình '),
                TextSpan(
                  text: 'ĐA NỀN TẢNG',
                  style: TextStyle(
                    color: Colors.orange.shade800,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                const TextSpan(text: ' với '),
                const TextSpan(
                  text: 'Flutter!',
                  style: TextStyle(
                    color: Colors.blue,
                    fontStyle: FontStyle.italic,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
