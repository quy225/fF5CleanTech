import 'dart:async';

import 'package:flutter/material.dart';

import 'notification_detail_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  bool autoNotification = true; // 🔥 automation toggle

  final List<String> banners = [
    "assets/images/bannerprofile.png",
    "assets/images/homebanner.png",
    "assets/images/bannerprofile.png",
  ];

  @override
  void initState() {
    super.initState();

    // 🔥 AUTO SLIDE BANNER
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        currentPage = (currentPage + 1) % banners.length;
        _pageController.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Column(
        children: [
          // ===== 🔥 BANNER SLIDER =====
          Stack(
            children: [
              SizedBox(
                height: 200,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: banners.length,
                  itemBuilder: (_, index) {
                    return Image.asset(
                      banners[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    );
                  },
                ),
              ),

              // 👉 overlay gradient
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // 👉 title
              const SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(
                    child: Text(
                      "Thông báo",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ===== 🔥 AUTOMATION CARD =====
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.notifications_active, color: Colors.white),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    "Bật thông báo thông minh",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Switch(
                  value: autoNotification,
                  onChanged: (v) {
                    setState(() {
                      autoNotification = v;
                    });
                  },
                  activeThumbColor: Colors.white,
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ===== 🔥 LIST =====
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _item(
                  context: context,
                  icon: Icons.emoji_events,
                  color: Colors.orange,
                  text: "Bạn đã đạt giải Khuyến khích",
                  isUnread: true,
                ),

                _item(
                  context: context,
                  icon: Icons.event,
                  color: Colors.blue,
                  text: "Thi vẽ tranh, viết khẩu hiệu",
                  isNavigate: true,
                ),

                _item(
                  context: context,
                  icon: Icons.error,
                  color: Colors.red,
                  text: "Báo cáo về bài viết của bạn",
                ),

                _item(
                  context: context,
                  icon: Icons.chat,
                  color: Colors.grey,
                  text: "Có người đã bình luận",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== ITEM =====
  Widget _item({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String text,
    bool isNavigate = false,
    bool isUnread = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (isNavigate) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NotificationDetailScreen()),
          );
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: isUnread ? const Color(0xFFEAF3FF) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.05)),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),

            if (isUnread)
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),

            const SizedBox(width: 6),
            const Icon(Icons.arrow_forward_ios, size: 14),
          ],
        ),
      ),
    );
  }
}
