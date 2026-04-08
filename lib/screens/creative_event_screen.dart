//DONE
import 'package:flutter/material.dart';

import 'submit_event_screen.dart';

class CreativeEventScreen extends StatelessWidget {
  const CreativeEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: Column(
        children: [
          // 🔥 HEADER
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                child: Image.asset(
                  "assets/images/bannerprofile.png",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Tái chế sáng tạo",
                          style: TextStyle(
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
            ],
          ),

          const SizedBox(height: 16),

          // 🔥 CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE3DF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.credit_card, color: Colors.blue),

                    const SizedBox(height: 16),

                    // 📍 THỂ THỨC
                    _row(
                      icon: Icons.location_on,
                      title: "Thể thức cuộc thi",
                      content: "Online\nThí sinh gửi ảnh chụp kèm tên,...",
                    ),

                    const SizedBox(height: 12),

                    // ⏰ THỜI GIAN
                    _row(
                      icon: Icons.access_time,
                      title: "Thời gian:",
                      content:
                          "• Phát động: 17/4/2025\n• Nộp sản phẩm: 17/5/2025\n• Chấm điểm – Triển lãm – Trao giải: 30/5/2025",
                    ),

                    const SizedBox(height: 12),

                    // 📢 MỤC ĐÍCH
                    _row(
                      icon: Icons.campaign,
                      title: "Mục đích:",
                      content:
                          "Khuyến khích học sinh/sinh viên sử dụng rác thải tái chế (như chai nhựa, giấy, lon thiếc...) để sáng tạo ra các sản phẩm hữu ích, góp phần nâng cao ý thức bảo vệ môi trường.",
                    ),

                    const Spacer(),

                    // 🔥 BUTTON
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubmitEventScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B4A2F),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Gửi bài dự thi",
                          style: TextStyle(color: Colors.white),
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
    );
  }

  // 🔥 ROW ITEM
  Widget _row({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon),

        const SizedBox(width: 8),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(content),
            ],
          ),
        ),
      ],
    );
  }
}
