import 'package:flutter/material.dart';

void main() {
  // จุดเริ่มต้นของแอป Flutter
  // runApp ใช้สั่งให้แอปเริ่มทำงาน
  runApp(const MyApp());
}

// ===================== คลาสหลักของแอป =====================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ชื่อแอป (ปกติไม่ค่อยแสดงให้ผู้ใช้เห็น)
      title: 'Flutter Demo',

      // ธีมสีหลักของแอป
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      // กำหนดหน้าแรกของแอป
      initialRoute: "/",

      // กำหนดเส้นทาง (Route) ของแต่ละหน้า
      routes: {
        "/": (context) => const MyHomePage(), // หน้าแรก
        "/second": (context) => const SecondPage(), // หน้าที่สอง
      },
    );
  }
}

// ===================== หน้าแรก =====================
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // ฟังก์ชันนี้ใช้สร้างข้อมูลเป็นแถว ๆ
  // เช่น เบอร์โทร, วันเกิด, ที่อยู่
  Widget buildInfoItem(
      Color bgColor,      // สีพื้นหลังของไอคอน
      IconData icon,      // ไอคอน
      String title,       // หัวข้อ
      String value,       // ข้อมูล
      ) {
    return Padding(
      // Padding = เว้นระยะห่างด้านใน
      // เว้นบน-ล่าง เพื่อไม่ให้แต่ละแถวติดกัน
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // กล่องไอคอนด้านซ้าย
          Container(
            // Padding ภายในกล่องไอคอน
            padding: const EdgeInsets.all(10),

            // ตกแต่งกล่อง
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),

            child: Icon(icon, size: 28, color: Colors.white),
          ),

          // SizedBox ใช้เว้นระยะห่างแนวนอน
          const SizedBox(width: 15),

          // ข้อความด้านขวา
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // หัวข้อ
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // ข้อมูลจริง
              Text(
                value,
                style: const TextStyle(fontSize: 15),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // SafeArea ป้องกันไม่ให้ UI โดนบังด้วยรอยบากหรือแถบสถานะ
        child: Column(
          children: [

            // ================== ส่วนหัว ==================
            Container(
              width: double.infinity, // กว้างเต็มหน้าจอ
              decoration: const BoxDecoration(color: Colors.blue),

              // Padding ด้านบน-ล่าง
              padding: const EdgeInsets.symmetric(vertical: 25),
              child: Column(
                children: [
                  // หัวข้อ
                  const Text(
                    "ข้อมูลส่วนตัว",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // รูปโปรไฟล์
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(90),
                    ),
                    child: ClipOval(
                      // ClipOval ทำให้รูปเป็นวงกลม
                      child: Image.network(
                        "https://i.pinimg.com/736x/60/c2/b4/60c2b4ee73200c31d9c9319fe39ad4b3.jpg",
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ชื่อ
                  const Text(
                    "Pattraporn Jaisiri",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // อีเมล
                  const Text(
                    "pattraporn.jaisiri@e-tech.ac.th",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // ================== เนื้อหา ==================
            Expanded(
              // Expanded ทำให้พื้นที่ส่วนนี้ขยายเต็มพื้นที่ที่เหลือ
              child: SingleChildScrollView(
                // ทำให้หน้าจอเลื่อนได้
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "ข้อมูลส่วนตัว",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // เรียกใช้ฟังก์ชัน buildInfoItem
                      buildInfoItem(
                        Colors.green.shade300,
                        Icons.phone,
                        "เบอร์โทรศัพท์",
                        "062-967-9395",
                      ),

                      buildInfoItem(
                        Colors.pink.shade300,
                        Icons.cake,
                        "วันเกิด",
                        "20 September 2005",
                      ),

                      buildInfoItem(
                        Colors.orange.shade300,
                        Icons.location_on,
                        "ที่อยู่",
                        "ชลบุรี",
                      ),

                      buildInfoItem(
                        Colors.deepPurple.shade300,
                        Icons.school,
                        "การศึกษา",
                        "วิทยาลัยเทคโนโลยีภาคตะวันออก (อี.เทค)",
                      ),

                      const SizedBox(height: 25),

                      // ปุ่มเปลี่ยนหน้า
                      Center(
                        child: ElevatedButton(
                          // กดแล้วไปหน้าที่สอง
                          onPressed: () =>
                              Navigator.pushNamed(context, "/second"),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 80,
                              vertical: 15,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),

                          child: const Text("Change Page"),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ===================== หน้าที่สอง =====================
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8EFF4),

      // AppBar พร้อมปุ่มย้อนกลับ
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8EFF4),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context), // กลับหน้าก่อน
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ===== รูปโปรไฟล์ + สถิติ =====
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                child: Row(
                  children: [
                    ClipOval(
                      child: Image.network(
                        "https://i.pinimg.com/736x/60/c2/b4/60c2b4ee73200c31d9c9319fe39ad4b3.jpg",
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          profileStat("5", "กำลังติดตาม"),
                          profileStat("828.1 K", "ผู้ติดตาม"),
                          profileStat("329.9 K", "ถูกใจและบันทึก"),
                        ],
                      ),
                    )
                  ],
                ),
              ),

              // ===== รูปโชว์ 2 ช่อง  =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 180,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: NetworkImage(
                              "https://i.pinimg.com/736x/08/aa/b7/08aab7d00dfc941ca756a9cebcfea5e1.jpg",
                            ),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Container(
                        height: 180,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: NetworkImage(
                              "https://i.pinimg.com/736x/48/9b/ae/489bae53f505f450c0df7e71095f044c.jpg",
                            ),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างตัวเลขสถิติ
  Widget profileStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
