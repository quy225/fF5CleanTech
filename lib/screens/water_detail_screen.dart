import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/comparea_screen.dart';

import 'check_water_screen.dart';
import 'direction_water_screen.dart';

class WaterDetailScreen extends StatelessWidget {
  const WaterDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Chi tiết trạm nước",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // MAP IMAGE
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 280,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                "assets/images/water_map.png",
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),

            // TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Trạm Hải Châu - Sơn Trà",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // TAGS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _tag("Có phí"),
                const SizedBox(width: 40),
                _tag("Hoạt động 24/7"),
              ],
            ),

            const SizedBox(height: 12),

            // INFO
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Địa chỉ: K40/05 Trần Văn Dư"),
                  Text("Khoảng cách: 0.3 Km kể từ vị trí của bạn"),
                  Text("Chất lượng nguồn nước: Rất tốt (đạt chuẩn)"),
                  Text("Đánh giá: ⭐⭐⭐⭐ (3.0)"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // BUTTON CHỈ ĐƯỜNG
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D8CF0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DirectionWaterScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.search),
                  label: const Text(
                    "Chỉ đường",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // 2 BUTTON DƯỚI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CompareaScreen(),
                          ),
                        );
                      },
                      child: const Text("Đánh giá"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CheckWaterScreen(),
                          ),
                        );
                      },
                      child: const Text("Kiểm tra nguồn nước"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }
}
