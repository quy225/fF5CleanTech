//DONE

import 'package:flutter/material.dart';

class EventDetailScreen extends StatelessWidget {
  final String title;

  const EventDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          // 🔥 HEADER + BANNER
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
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            title,
                            style: const TextStyle(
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
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 🔥 CARD DETAIL
          Padding(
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
                  // ICON
                  const Icon(Icons.beach_access, color: Colors.blue),

                  const SizedBox(height: 16),

                  // 📍 ĐỊA ĐIỂM
                  _rowItem(
                    icon: Icons.location_on,
                    title: "Địa điểm:",
                    content: "Hòa Hải, Ngũ Hành Sơn, Đà Nẵng, Việt Nam",
                  ),

                  const SizedBox(height: 12),

                  // ⏰ THỜI GIAN
                  _rowItem(
                    icon: Icons.access_time,
                    title: "Thời gian:",
                    content: "7:00AM - 11:00AM 12/04/2025",
                  ),

                  const SizedBox(height: 12),

                  // 📢 MÔ TẢ
                  _rowItem(
                    icon: Icons.campaign,
                    title: "Mô tả:",
                    content: "Dọn rác quanh khu vực bãi biển,...",
                  ),

                  const SizedBox(height: 12),

                  // 📝 GHI CHÚ
                  _rowItem(
                    icon: Icons.note,
                    title: "Ghi chú:",
                    content: "Khi đi mang dụng cụ,...",
                  ),

                  const SizedBox(height: 30),

                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Đã đăng kí",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 ITEM ROW
  Widget _rowItem({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22),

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
