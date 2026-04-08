import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/water_sample_screen.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 80,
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
                        "BÀI ĐÁNH GIÁ",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ===== SUMMARY =====
                  const Text(
                    "Tóm tắt bài đánh giá",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      // PROGRESS
                      Expanded(
                        child: Column(
                          children: [
                            _progress(5, 0.7),
                            _progress(4, 0.4),
                            _progress(3, 0.6),
                            _progress(2, 0.3),
                            _progress(1, 0.2),
                          ],
                        ),
                      ),

                      const SizedBox(width: 10),

                      // AVG RATING
                      Column(
                        children: [
                          const Text(
                            "3.5",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          _starRow(3.5),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // USER RATING
                  Row(
                    children: [const Text("Đánh giá của bạn: "), _starRow(0)],
                  ),

                  const SizedBox(height: 16),

                  // ===== LIST =====
                  _reviewItem(
                    name: "Hồ Văn Quý",
                    date: "19/05/2025",
                    content: "10 điểm cô ơi",
                    rating: 5,
                    images: ["assets/images/matnuoc.png"],
                  ),
                  _reviewItem(
                    name: "Nguyễn Văn Ngân",
                    date: "2/04/2026",
                    content: "Nước sạch, vòi hoạt động tốt, rất tiện lợi",
                    rating: 5,
                  ),

                  _reviewItem(
                    name: "Phan Phúc Toàn",
                    date: "12/04/2025",
                    content: "Mất nước không đúng như thông báo",
                    rating: 3,
                  ),
                  _reviewItem(
                    name: "Nguyễn Thanh Hoài",
                    date: "12/04/2025",
                    content: "Mất nước không đúng như thông báo",
                    rating: 3,
                    images: ["assets/images/matnuoc1.png"],
                  ),
                  _reviewItem(
                    name: "Nguyễn Đặng Như Vũ",
                    date: "12/04/2025",
                    content: "Mất nước không đúng như thông báo",
                    rating: 3,
                    images: ["assets/images/matnuoc.png"],
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),

            // BUTTON
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: 200,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D8CF0),
                    padding: const EdgeInsets.symmetric(vertical: 14),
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
                    "VIẾT ĐÁNH GIÁ",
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

  // ===== PROGRESS =====
  Widget _progress(int star, double value) {
    return Row(
      children: [
        SizedBox(
          width: 20,
          child: Text("$star", style: const TextStyle(fontSize: 12)),
        ),
        Expanded(
          child: Stack(
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              FractionallySizedBox(
                widthFactor: value,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ===== STAR =====
  Widget _starRow(double rating) {
    return Row(
      children: List.generate(5, (index) {
        if (index < rating.floor()) {
          return const Icon(Icons.star, color: Colors.yellow, size: 18);
        } else {
          return const Icon(Icons.star_border, color: Colors.yellow, size: 18);
        }
      }),
    );
  }

  // ===== ITEM =====
  Widget _reviewItem({
    required String name,
    required String date,
    required String content,
    required int rating,
    List<String>? images,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(date, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              _starRow(rating.toDouble()),
            ],
          ),

          const SizedBox(height: 10),

          Text(content),

          if (images != null) ...[
            const SizedBox(height: 10),
            Row(
              children: images
                  .map(
                    (e) => Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        height: 60,
                        child: Image.asset(e, fit: BoxFit.cover),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
