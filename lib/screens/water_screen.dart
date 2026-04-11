import 'package:flutter/material.dart';

import 'search_by_image_screen.dart';
import 'voice_search_screen.dart';
import 'water_detail_screen.dart';

class WaterScreen extends StatefulWidget {
  const WaterScreen({super.key});

  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  List<Map<String, dynamic>> stations = [
    {"title": "Hải Châu - Sơn Trà", "distance": 0.3, "free": true},
    {"title": "Ngũ Hành Sơn", "distance": 1.2, "free": false},
    {"title": "Thanh Khê", "distance": 0.8, "free": true},
  ];

  List<Map<String, dynamic>> filtered = [];

  bool isLoading = true;
  String searchText = "";
  bool isNearest = false;

  @override
  void initState() {
    super.initState();
    _fakeLoad();
  }

  Future<void> _fakeLoad() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      filtered = stations;
      isLoading = false;
    });
  }

  void _search(String value) {
    setState(() {
      searchText = value;
      filtered = stations
          .where((e) => e["title"].toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  void _sortNearest() {
    setState(() {
      isNearest = !isNearest;
      filtered.sort((a, b) => a["distance"].compareTo(b["distance"]));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),

        leading: Container(
          margin: const EdgeInsets.all(8),

          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),

        title: const Text(
          "Tìm nước sạch",
          style: TextStyle(color: Colors.white),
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

                Expanded(
                  child: TextField(
                    onChanged: _search,
                    decoration: const InputDecoration(
                      hintText: "Tìm kiếm trạm nước...",
                      border: InputBorder.none,
                    ),
                  ),
                ),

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
              _chip("Tất cả", !isNearest, () {
                setState(() {
                  filtered = stations;
                  isNearest = false;
                });
              }),
              _chip("Gần nhất", isNearest, _sortNearest),
            ],
          ),

          const SizedBox(height: 12),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 200,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.hardEdge,
            child: Image.asset(
              "assets/images/water_map.png",
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          // LIST AUTO
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return _item(item);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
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
  final Map<String, dynamic> data;

  const _item(this.data);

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
            const Icon(Icons.water_drop, size: 30, color: Colors.blue),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data["title"]),
                  Text(
                    "${data["distance"]} Km - ${data["free"] ? "Miễn phí" : "Có phí"}",
                    style: const TextStyle(fontSize: 12),
                  ),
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
