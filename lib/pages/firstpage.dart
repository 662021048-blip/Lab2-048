import 'package:flutter/material.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6ECEA),
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF404DFF),
        elevation: 6,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              /// รูปโปรไฟล์ + Gradient + Shadow
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF404DFF),
                      Color(0xFF6A7CFF),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage("assets/ไมค์กี้.jpg"),
                ),
              ),

              const SizedBox(height: 25),

              /// ชื่อ
              const Text(
                "Kittipong Phetmak",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),

              const SizedBox(height: 6),

              /// คำอธิบายสั้น
              Text(
                "Computer Science Student",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 25),

              /// Card ข้อมูลส่วนตัว
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                  child: Column(
                    children: [
                      infoRow(Icons.cake, "11 March 2005"),
                      divider(),
                      infoRow(Icons.call, "093-597-7201"),
                      divider(),
                      infoRow(Icons.mail, "662021048@tsu.ac.th"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// footer
              Text(
                "kittipong",
                style: TextStyle(
                  color: Colors.grey.shade500,
                  letterSpacing: 3,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// แถวข้อมูล
  static Widget infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF404DFF)),
          const SizedBox(width: 15),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// เส้นคั่น
  static Widget divider() {
    return Divider(
      color: Colors.grey.shade300,
      thickness: 1,
      height: 25,
    );
  }
}
