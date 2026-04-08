import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/review_history_screen.dart';

class ReportPollutionScreen extends StatelessWidget {
  const ReportPollutionScreen({super.key});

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
                        "BÁO CÁO Ô NHIỄM",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ===== BODY =====
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Loại ô nhiễm:", style: TextStyle(fontSize: 13)),
                    const SizedBox(height: 6),
                    Container(
                      height: 70,
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "Xả thải công nghiệp, rác thải sinh hoạt...",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),

                    const Text("Vị trí:", style: TextStyle(fontSize: 13)),
                    const SizedBox(height: 6),
                    Container(
                      height: 70,
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "Thanh Khê - Đà Nẵng",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),

                    const Text("Mô tả:", style: TextStyle(fontSize: 13)),
                    const SizedBox(height: 6),

                    Container(
                      height: 300,
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "pH thấp, độ đục cao...",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text("Hình ảnh:", style: TextStyle(fontSize: 13)),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        _image("assets/images/rponhiem.png"),
                        const SizedBox(width: 12),
                        _image("assets/images/rponhiem.png"),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // ===== BUTTON =====
                    Center(
                      child: SizedBox(
                        width: 200,
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D8CF0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ReviewHistoryScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "GỬI BÁO CÁO",
                            style: TextStyle(
                              fontSize: 16,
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
          ],
        ),
      ),
    );
  }

  // ===== IMAGE =====
  Widget _image(String path) {
    return Expanded(
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
        ),
      ),
    );
  }
}
