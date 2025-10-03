import 'package:flutter/material.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  int qty = 1; // ✅ ตัวแปร state ค่าเริ่มต้น

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // แสดงค่า qty
          Text(
            "$qty",
            style: const TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // ปุ่มเพิ่มค่า
          OutlinedButton(
            onPressed: () {
              setState(() {
                qty += 1;
              });
            },
            child: const Text(
              "+",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          // ปุ่มลดค่า
          OutlinedButton(
            onPressed: () {
              setState(() {
                qty -= 1;
              });
            },
            child: const Text(
              "-",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
