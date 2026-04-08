import 'package:flutter/material.dart';

import 'water_sample_screen.dart';

class ReviewHistoryScreen extends StatefulWidget {
  const ReviewHistoryScreen({super.key});

  @override
  State<ReviewHistoryScreen> createState() => _ReviewHistoryScreenState();
}

class _ReviewHistoryScreenState extends State<ReviewHistoryScreen> {
  int selectedTab = 0; // 0: địa điểm, 1: thời gian

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              height: 70,
              decoration: const BoxDecoration(
                color: Color(0xFF2D8CF0),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "LỊCH SỬ ĐÁNH GIÁ",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ===== FILTER =====
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Text("Lọc theo: "),
                  const SizedBox(width: 40),
                  _filterChip("Địa điểm", 0),
                  const SizedBox(width: 40),
                  _filterChip("Thời gian", 1),
                ],
              ),
            ),

            // ===== TAB THỜI GIAN =====
            if (selectedTab == 1) ...[
              const SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Chọn khoảng thời gian"),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(child: _dateBox("15/04/2025")),
                        const SizedBox(width: 10),
                        Expanded(child: _dateBox("21/04/2025")),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text("Lọc nhanh"),
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _Quick("7 ngày", true),
                        _Quick("14 ngày", false),
                        _Quick("30 ngày", false),
                        _Quick("90 ngày", false),
                      ],
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 16),

            // ===== LIST =====
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  _Item("Thanh Khê", "21/04/2025", 70, "Tốt"),
                  _Item("Biển Non Nước", "20/04/2025", 80, "Tốt"),
                  _Item("BIển Nguyễn Tất Thành", "20/04/2025", 60, "TB"),
                  _Item("Liên Chiểu", "18/04/2025", 40, "Kém"),
                  _Item("Hải châu", "16/04/2025", 65, "Tốt"),
                  _Item("Biển Nam Ô", "16/04/2025", 45, "Kém"),
                ],
              ),
            ),

            // ===== BUTTON =====
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: 220,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D8CF0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WaterSampleScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "TẠO ĐÁNH GIÁ MỚI",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== CHIP =====
  Widget _filterChip(String text, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selectedTab == index
              ? const Color(0xFF2D8CF0)
              : Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selectedTab == index ? Colors.white : Colors.black,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  // ===== DATE BOX =====
  Widget _dateBox(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(text), const Icon(Icons.calendar_today, size: 16)],
      ),
    );
  }
}

// ===== QUICK FILTER =====
class _Quick extends StatelessWidget {
  final String text;
  final bool active;

  const _Quick(this.text, this.active);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2D8CF0) : Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: active ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}

// ===== ITEM =====
class _Item extends StatelessWidget {
  final String name;
  final String date;
  final int percent;
  final String status;

  const _Item(this.name, this.date, this.percent, this.status);

  @override
  Widget build(BuildContext context) {
    Color color = status == "Tốt"
        ? Colors.green
        : status == "TB"
        ? Colors.orange
        : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("Ngày: $date", style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 6),
                Text(
                  "Chỉ số tổng hợp: $percent%",
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 6),
                Stack(
                  children: [
                    Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: percent / 100,
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Center(
              child: Text(status, style: const TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
