import 'package:flutter/material.dart';

import 'collection_point_detail_screen.dart';

class CollectionPointScreen extends StatefulWidget {
  const CollectionPointScreen({super.key});

  @override
  State<CollectionPointScreen> createState() => _CollectionPointScreenState();
}

class _CollectionPointScreenState extends State<CollectionPointScreen>
    with SingleTickerProviderStateMixin {
  String search = "";
  String filter = "Gần nhất";

  final List<Map<String, dynamic>> data = [
    {"title": "Trạm Nguyễn Văn Linh", "distance": 1.2, "rating": 4},
    {"title": "Trạm Hải Châu", "distance": 0.3, "rating": 5},
    {"title": "Trạm Ngũ Hành Sơn", "distance": 2.1, "rating": 3},
  ];

  List<Map<String, dynamic>> get filtered {
    List<Map<String, dynamic>> list = data.where((e) {
      return e["title"].toLowerCase().contains(search.toLowerCase());
    }).toList();

    if (filter == "Gần nhất") {
      list.sort((a, b) => a["distance"].compareTo(b["distance"]));
    } else {
      list.sort((b, a) => a["rating"].compareTo(b["rating"]));
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            height: 100,
            color: const Color(0xFF2D8CF0),
            child: SafeArea(
              child: Stack(
                children: [
                  // 🔙 BACK BUTTON
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),

                  // 🎯 TITLE CENTER CHUẨN
                  const Center(
                    child: Text(
                      "Danh sách điểm thu gom",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22, // 🔥 đúng yêu cầu
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // ===== SEARCH =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: InputDecoration(
                hintText: "Tìm kiếm...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: const Icon(Icons.mic),
                filled: true,
                fillColor: Colors.blue[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ===== FILTER =====
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _chip("Gần nhất"),
              const SizedBox(width: 10),
              _chip("Đánh giá cao"),
            ],
          ),

          const SizedBox(height: 10),

          // ===== LIST =====
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final item = filtered[i];

                return TweenAnimationBuilder(
                  duration: Duration(milliseconds: 300 + i * 100),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (_, double value, _) {
                    return Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: Opacity(opacity: value, child: _item(item)),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2D8CF0),
        onPressed: () {},
        child: const Icon(Icons.my_location),
      ),
    );
  }

  // ===== CHIP =====
  Widget _chip(String text) {
    final active = filter == text;

    return GestureDetector(
      onTap: () => setState(() => filter = text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF2D8CF0) : Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(color: active ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  // ===== ITEM =====
  Widget _item(Map item) {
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
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.red),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item["title"]),
                  const Text("Địa chỉ giả lập", style: TextStyle(fontSize: 12)),
                  Text(
                    "${item["distance"]} Km",
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),

            Row(
              children: List.generate(
                5,
                (i) => Icon(
                  i < item["rating"] ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
