//DONE
import 'package:flutter/material.dart';

import 'notification_detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          // 🔥 HEADER (KHÔNG BACK)
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                child: Image.asset(
                  "assets/images/bannerprofile.png",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: Text(
                      "Thông báo",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 🔥 LIST
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _item(
                  context: context,
                  icon: Icons.credit_card,
                  color: Colors.blue,
                  text: "Bạn đã đạt giải Khuyến khích...",
                ),

                _item(
                  context: context,
                  icon: Icons.credit_card,
                  color: Colors.blue,
                  text: "Thi vẽ tranh, viết khẩu hiệu,...",
                  isNavigate: true, // 👉 chỉ cái này được click
                ),

                _item(
                  context: context,
                  icon: Icons.error,
                  color: Colors.red,
                  text: "Báo cáo về bài viết của bạn ...",
                ),

                _item(
                  context: context,
                  icon: Icons.chat_bubble_outline,
                  color: Colors.grey,
                  text: "08412324245xx Đã bình luận...",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 ITEM
  Widget _item({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String text,
    bool isNavigate = false,
  }) {
    return GestureDetector(
      onTap: isNavigate
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NotificationDetailScreen(),
                ),
              );
            }
          : null,

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F8F8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
        ),

        child: Row(
          children: [
            Icon(icon, color: color, size: 24),

            const SizedBox(width: 12),

            Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),

            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
