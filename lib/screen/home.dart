import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  // ✅ ฟังก์ชันแปลง Enum → Path ของรูป
  String getFoodImage(Foodpic foodpic) {
    switch (foodpic) {
      case Foodpic.menu1:
        return "assets/images/1.png";
      case Foodpic.menu2:
        return "assets/images/2.png";
      case Foodpic.menu3:
        return "assets/images/3.png";
      case Foodpic.menu4:
        return "assets/images/4.png";
      case Foodpic.menu5:
        return "assets/images/5.png";
      case Foodpic.menu6:
        return "assets/images/6.png";
      case Foodpic.menu7:
        return "assets/images/7.png";
    }
  }

  // ✅ ฟังก์ชันเลือกสีพื้นหลังแบบสดใส
  Color getBackgroundColor(String type) {
    switch (type) {
      case "ต้ม":
        return Colors.orangeAccent.shade100;
      case "สุขภาพ":
        return Colors.greenAccent.shade100;
      case "หลักสูตร":
        return Colors.pinkAccent.shade100;
      case "คาร์โบไฮเดรต":
        return Colors.purpleAccent.shade100;
      case "ของทอด":
        return Colors.yellowAccent.shade100;
      case "ฟาสต์ฟู้ด":
        return Colors.blueAccent.shade100;
      default:
        return Colors.tealAccent.shade100; // fallback สดใสเหมือนกัน
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: emp.length,
      itemBuilder: (context, index) {
        final food = emp[index];
        return Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: getBackgroundColor(food.type), // ✅ สีสดใสตามประเภท
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ✅ ข้อความอาหาร
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "ประเภทอาหาร : ${food.type}",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    "ส่วนประกอบ : ${food.component}",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "ราคา : ${food.price} บาท",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),

              // ✅ รูปอาหารขนาด 70x70
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  getFoodImage(food.foodpic),
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
