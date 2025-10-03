// ✅ Enum เก็บรูปอาหาร
enum Foodpic { menu1, menu2, menu3, menu4, menu5, menu6, menu7 }

// ✅ สร้างคลาส FoodMenu
class FoodMenu {
  final String name;       // ชื่อเมนู
  final String type;       // ประเภทอาหาร
  final String component;  // ส่วนประกอบ
  final int price;         // ราคา
  final Foodpic foodpic;   // Enum สำหรับรูป

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
  });
}

// ✅ ข้อมูลอาหาร 7 เมนู
List<FoodMenu> emp = [
  FoodMenu(
    name: "สุกี้รวมมิตร",
    type: "ต้ม",
    component: "ผัก, วุ้นเส้น, หมู, ไข่ไก่",
    price: 299,
    foodpic: Foodpic.menu1,
  ),
  FoodMenu(
    name: "สลัดผัก",
    type: "สุขภาพ",
    component: "ผักกาด, มะเขือเทศ, แครอท, น้ำสลัด",
    price: 159,
    foodpic: Foodpic.menu2,
  ),
  FoodMenu(
    name: "สเต็กหมู",
    type: "ปิ้งย่าง",
    component: "หมูสเต็ก, ซอสเกรวี่, มันบด",
    price: 459,
    foodpic: Foodpic.menu3,
  ),
  FoodMenu(
    name: "เบอร์เกอร์ชีส",
    type: "ฟาสต์ฟู้ด",
    component: "ขนมปัง, เนื้อ, ชีส, ผักกาดแก้ว",
    price: 199,
    foodpic: Foodpic.menu4,
  ),
  FoodMenu(
    name: "พิซซ่า",
    type: "อบ",
    component: "แป้ง, ชีส, ซอสมะเขือเทศ, ไส้กรอก",
    price: 299,
    foodpic: Foodpic.menu5,
  ),
  FoodMenu(
    name: "บะหมี่น้ำ",
    type: "ก๋วยเตี๋ยว",
    component: "เส้นบะหมี่, น้ำซุป, ลูกชิ้นหมู",
    price: 89,
    foodpic: Foodpic.menu6,
  ),
  FoodMenu(
    name: "ราเมงญี่ปุ่น",
    type: "ซุป",
    component: "เส้นราเมง, ไข่ต้ม, หมูชาชู",
    price: 159,
    foodpic: Foodpic.menu7,
  ),
];
