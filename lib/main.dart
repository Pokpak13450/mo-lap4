import 'package:flutter/material.dart';
import 'screen/home.dart';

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
          title: const Text("CET App ID:149"), // ✅ ใช้รหัส 149
          backgroundColor: Colors.orange,      // ✅ AppBar สีส้ม
          centerTitle: true,
        ),
        body: const Home(),
      ),
    );
  }
}
