//DONE

import 'package:flutter/material.dart';

import 'creative_event_screen.dart';
import 'event_detail_screen.dart';

class ListEventRegisteredScreen extends StatelessWidget {
  const ListEventRegisteredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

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
                          "Sự kiện",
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

          const SizedBox(height: 12),

          // 🔥 LIST
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _item(context, "Nhặt rác bờ biển A"),
                _item(context, "Nhặt rác bờ biển B"),
                _item(context, "Nhặt rác bờ biển C"),
                _item(context, "Đánh giá nguồn nước"),
                _item(context, "Tái chế sáng tạo"),
                _item(context, "Triển lãm hành trình của rác"),
                _item(context, "Thi vẽ tranh, viết khẩu hiệu"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 ITEM UI CHUẨN FIGMA
  Widget _item(BuildContext context, String title) {
    IconData icon;
    Color iconColor;

    // 👉 phân loại icon theo Figma
    if (title.contains("Nhặt rác")) {
      icon = Icons.beach_access;
      iconColor = Colors.blue;
    } else if (title.contains("Đánh giá")) {
      icon = Icons.star;
      iconColor = Colors.orange;
    } else {
      icon = Icons.credit_card;
      iconColor = Colors.blue[800]!;
    }

    return GestureDetector(
      onTap: () {
        if (title == "Tái chế sáng tạo") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreativeEventScreen()),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EventDetailScreen(title: title)),
          );
        }
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F8F8), // 👉 màu xám nhạt giống figma
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
        ),

        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 26),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
