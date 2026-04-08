import 'package:flutter/material.dart';

import 'share_screen.dart';

class DirectionWaterScreen extends StatelessWidget {
  const DirectionWaterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      // ===== APPBAR =====
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Đường đi",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 28,
          ),
        ),
        centerTitle: true,
      ),

      body: Stack(
        children: [
          // ===== MAP FULL SCREEN =====
          Positioned(
            top: 5, // 👉 dưới AppBar
            left: 12,
            right: 12,
            bottom: 120, // 👉 chừa chỗ cho bottom card
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "assets/images/point_map.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          // ===== BOTTOM CARD =====
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // HANDLE
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // TITLE
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "Trạm Hải Châu - Sơn Trà",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ShareScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.share),
                      ),

                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // INFO
                  Row(
                    children: const [
                      Text("⭐ 3.0 (1147)"),
                      SizedBox(width: 10),
                      Icon(Icons.directions_car, size: 16),
                      SizedBox(width: 4),
                      Text("5 phút"),
                    ],
                  ),

                  const SizedBox(height: 4),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Mở cả ngày",
                      style: TextStyle(color: Colors.green),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // BUTTONS
                  Row(
                    children: [
                      _btn("Đường đi", Icons.alt_route),
                      _btn("Bắt đầu", Icons.navigation),
                      _btn("Gọi", Icons.phone),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // IMAGE LIST
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            "assets/images/place1.png",
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            "assets/images/place1.png",
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // BUTTON
  Widget _btn(String text, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.blue[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18),
            const SizedBox(height: 4),
            Text(text, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
