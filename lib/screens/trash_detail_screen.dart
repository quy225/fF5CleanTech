//DONE
import 'package:flutter/material.dart';

import 'collection_point_screen.dart';

class TrashDetailScreen extends StatelessWidget {
  const TrashDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      // ===== APPBAR =====
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Cách xử lý rác thải",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),

      // ===== BODY =====
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // ===== IMAGE =====
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                "assets/images/huuco.png", // 👉 đổi đúng tên ảnh của bạn
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // ===== CONTENT =====
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== NHẬN BIẾT =====
                  Text(
                    "Cách nhận biết:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text("+ Lá úa, héo, dập."),
                  Text("+ Vỏ rau củ (vỏ khoai, hành, cà rốt...)."),
                  Text("+ Gốc rễ, cọng, rau quả thối/mốc."),

                  SizedBox(height: 16),

                  // ===== XỬ LÝ =====
                  Text(
                    "Cách xử lý",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text("+ Cắt nhỏ rác rau củ."),
                  Text("+ Trộn với lá khô, giấy vụn."),
                  Text(
                    "+ Ủ trong thùng, đảo đều → dùng làm phân bón sau 1–3 tháng.",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ===== BUTTON =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CollectionPointScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Tìm điểm thu gom",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
