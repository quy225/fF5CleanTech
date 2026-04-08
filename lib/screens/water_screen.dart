import 'package:flutter/material.dart';

import 'search_by_image_screen.dart';
import 'station_list_screen.dart';
import 'voice_search_screen.dart';
import 'water_detail_screen.dart';

class WaterScreen extends StatelessWidget {
  const WaterScreen({super.key});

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
          "Tìm nước sạch",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          // SEARCH
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            height: 50,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                const Icon(Icons.search),
                const SizedBox(width: 10),
                const Expanded(child: Text("Tìm kiếm trạm nước...")),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SearchByImageScreen(),
                      ),
                    );
                  },
                  child: const Icon(Icons.camera_alt),
                ),

                const SizedBox(width: 10),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const VoiceSearchScreen(),
                      ),
                    );
                  },
                  child: const Icon(Icons.mic),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // FILTER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _chip("Tất cả", true, context),
              _chip("Gần nhất", false, context),
            ],
          ),

          const SizedBox(height: 12),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 280,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),

            clipBehavior: Clip.hardEdge, // 🔥 để bo góc ảnh
            child: Image.asset(
              "assets/images/water_map.png", // 👉 đổi đúng tên file của bạn
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          // LIST
          Expanded(
            child: ListView(
              children: const [
                _item("Trạm Hải Châu - Sơn Trà", "0.3 Km - Miễn phí"),
                _item("Trạm Hải Châu - Sơn Trà", "0.3 Km - Có phí"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, bool active, BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (text == "Gần nhất") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StationListScreen()),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.blue[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(color: active ? Colors.white : Colors.black),
        ),
      ),
    );
  }
}

class _item extends StatelessWidget {
  final String title;
  final String sub;

  const _item(this.title, this.sub);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WaterDetailScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.blue[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.remove_red_eye),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                  Text(sub, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.star, color: Colors.yellow),
          ],
        ),
      ),
    );
  }
}
