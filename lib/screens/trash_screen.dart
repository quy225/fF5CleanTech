import 'package:flutter/material.dart';

import 'scan_trash_screen.dart';
import 'trash_classify_screen.dart';

class TrashScreen extends StatefulWidget {
  const TrashScreen({super.key});

  @override
  State<TrashScreen> createState() => _TrashScreenState();
}

class _TrashScreenState extends State<TrashScreen> {
  String selectedFilter = "Tất cả";
  String searchText = "";

  Offset marker = const Offset(150, 80);

  List<Map<String, dynamic>> stations = [
    {
      "name": "Trạm Nguyễn Văn Linh",
      "sub": "0.3 km - Miễn phí 4.5 ⭐",
      "visited": false,
    },
    {
      "name": "Trạm Xô Viết Nghệ Tĩnh",
      "sub": "3 km - Miễn phí 4.9 ⭐",
      "visited": true,
    },
  ];

  List<Map<String, dynamic>> get filtered {
    return stations.where((s) {
      final matchSearch = s["name"].toLowerCase().contains(
        searchText.toLowerCase(),
      );

      final matchFilter = selectedFilter == "Tất cả"
          ? true
          : selectedFilter == "Đã đến"
          ? s["visited"]
          : !s["visited"];

      return matchSearch && matchFilter;
    }).toList();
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
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: const BoxDecoration(color: Color(0xFF2D8CF0)),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Trạm xử lý rác thải",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ===== SEARCH =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (v) {
                setState(() => searchText = v);
              },
              decoration: InputDecoration(
                hintText: "Tìm kiếm trạm...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ===== FILTER =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _filter("Tất cả"),
              _filter("Gần đây"),
              _filter("Đã đến"),
            ],
          ),

          const SizedBox(height: 10),

          // ===== MAP (FAKE XỊN) =====
          Container(
            height: 180,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: GestureDetector(
                onTapDown: (d) {
                  setState(() => marker = d.localPosition);
                },
                child: InteractiveViewer(
                  maxScale: 4,
                  child: Stack(
                    children: [
                      Image.asset(
                        "assets/images/map.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        left: marker.dx - 12,
                        top: marker.dy - 24,
                        child: const Icon(Icons.location_on, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ===== ACTION =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D8CF0),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TrashClassifyScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Phân loại",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.qr_code_scanner),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ScanTrashScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ===== LIST =====
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final item = filtered[i];

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6ECF8),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.red),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["name"]),
                            Text(
                              item["sub"],
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),

                      // 🔥 toggle visited
                      IconButton(
                        icon: Icon(
                          item["visited"]
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          color: item["visited"] ? Colors.green : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            item["visited"] = !item["visited"];
                          });
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ===== FILTER =====
  Widget _filter(String text) {
    final active = selectedFilter == text;

    return GestureDetector(
      onTap: () {
        setState(() => selectedFilter = text);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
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
}
