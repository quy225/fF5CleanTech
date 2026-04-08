//DONE

import 'package:flutter/material.dart';

import 'collection_point_detail_screen.dart';

class CollectionPointScreen extends StatelessWidget {
  const CollectionPointScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          // 🔥 HEADER
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            color: const Color(0xFF2D8CF0),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Danh sách điểm thu gom",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 SEARCH
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFBFE0F0),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search),
                  SizedBox(width: 10),
                  Expanded(child: Text("Tìm kiếm điểm thu gom ...")),
                  Icon(Icons.mic),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // 🔥 FILTER
          const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Chip(
                label: Text("Gần nhất"),
                backgroundColor: Color(0xFF2D8CF0),
                labelStyle: TextStyle(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 🔥 LIST
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                _Item("Trạm thu gom Nguyễn Văn Linh", "1.2 Km"),
                _Item("Trạm Hải Châu - Sơn Trà", "0.3 Km"),
                _Item("Trạm Ngũ Hành Sơn", "0.3 Km"),
                _Item("Trạm Ngũ Hành Sơn", "0.3 Km"),
              ],
            ),
          ),
        ],
      ),

      // 🔥 FLOAT BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2D8CF0),
        onPressed: () {},
        child: const Icon(Icons.stop),
      ),
    );
  }
}

// 🔥 ITEM CARD (CLICK ĐƯỢC)
class _Item extends StatelessWidget {
  final String title;
  final String distance;

  const _Item(this.title, this.distance);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CollectionPointDetailScreen(),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFBFE0F0),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.remove_red_eye, color: Colors.blue),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "D5 Phó Lê Thái Tổ",
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(distance, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),

            Row(
              children: const [
                Icon(Icons.star, color: Colors.amber, size: 18),
                Icon(Icons.star, color: Colors.amber, size: 18),
                Icon(Icons.star, color: Colors.amber, size: 18),
                Icon(Icons.star, color: Colors.amber, size: 18),
                Icon(Icons.star_border, color: Colors.amber, size: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
