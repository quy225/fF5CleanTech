//DONE
import 'package:flutter/material.dart';

class DirectionScreen extends StatelessWidget {
  const DirectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        elevation: 0,
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          "Điểm thu gom rác",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ===== MAP IMAGE =====
          Container(
            margin: const EdgeInsets.all(10),
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    "assets/images/point_map.png", // 👉 nhớ thêm vào pubspec.yaml
                    fit: BoxFit.cover,
                  ),
                ),

                // 👉 Optional: icon vị trí
              ],
            ),
          ),

          const SizedBox(height: 30),

          // ===== INFO CARD =====
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 0),
            padding: const EdgeInsets.all(56),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Trạm thu gom Nguyễn Văn Linh",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text("Loại rác nhận: Nhựa, kim loại, giấy"),
                SizedBox(height: 5),
                Text("Mở cửa: 7:00AM - 19:00PM"),
                SizedBox(height: 5),
                Text("Khoảng cách: 1.2Km"),
              ],
            ),
          ),

          const Spacer(),

          // ===== BUTTON =====
          Padding(
            padding: const EdgeInsets.all(26),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D8CF0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: navigate or open detail
                },
                child: const Text(
                  "Xem",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
