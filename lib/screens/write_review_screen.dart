import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/review_screen.dart';

class WriteReviewScreen extends StatelessWidget {
  const WriteReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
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
                        "VIẾT ĐÁNH GIÁ",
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

            const SizedBox(height: 12),

            // ===== BODY =====
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Đánh giá trạm nước",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 12),

                      _rating("Chất lượng nước", 4),
                      _rating("Dịch vụ", 5),
                      _rating("Vệ sinh", 3),

                      const SizedBox(height: 12),

                      const Text("Nhận xét của bạn"),
                      const SizedBox(height: 6),

                      Container(
                        height: 100,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "Nước sạch, không mùi. Vị nhạt, phù hợp tiêu chuẩn.\n"
                          "Nhân viên phục vụ nhiệt tình. Khu vực trạm sạch sẽ.\n"
                          "Khuyến nghị sử dụng",
                          style: TextStyle(fontSize: 12),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text("Thêm ảnh"),
                      const SizedBox(height: 8),

                      Row(
                        children: [
                          _imageItem("assets/images/img1.png"),
                          const SizedBox(width: 8),
                          _imageItem("assets/images/img2.png"),
                          const SizedBox(width: 8),
                          _addImageBox(),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // BUTTON
                      Center(
                        child: SizedBox(
                          width: 200,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D8CF0),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ReviewScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "TIẾP THEO",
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== RATING =====
  Widget _rating(String title, int star) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: List.generate(5, (index) {
              return Icon(
                index < star ? Icons.star : Icons.star_border,
                color: Colors.yellow,
              );
            }),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  // ===== IMAGE ITEM =====
  Widget _imageItem(String path) {
    return Expanded(
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
        ),
      ),
    );
  }

  // ===== ADD IMAGE =====
  Widget _addImageBox() {
    return Expanded(
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.shade400,
            style: BorderStyle.solid,
          ),
        ),
        child: const Icon(Icons.camera_alt, color: Color(0xFF2D8CF0)),
      ),
    );
  }
}
