import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/water_source_review_screen.dart';

import 'list_event_registered_screen.dart';
import 'trash_screen.dart';
import 'water_loading_screen.dart';

class HomeMapScreen extends StatelessWidget {
  const HomeMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ===== HEADER BANNER =====
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                    child: Image.asset(
                      'assets/images/homebanner.png',
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(30),
                      ),
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.4),
                          Colors.transparent,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),

                  const Positioned(
                    left: 20,
                    bottom: 20,
                    child: Text(
                      "Smart Water System",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ===== USER CARD =====
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.05),
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "User",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Xin chào 👋",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ===== QUICK ACTION =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _quickBtn(Icons.analytics, "Phân tích", () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WaterSourceReviewScreen(),
                        ),
                      );
                    }),
                    _quickBtn(Icons.delete, "Rác", () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TrashScreen()),
                      );
                    }),
                    _quickBtn(Icons.water_drop, "Nước", () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WaterLoadingScreen(),
                        ),
                      );
                    }),
                    _quickBtn(Icons.event, "Sự kiện", () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ListEventRegisteredScreen(),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ===== AUTOMATION CARD 🔥 =====
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_mode, color: Colors.white, size: 36),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "Bật tự động cảnh báo ô nhiễm nước",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Switch(
                      value: true,
                      onChanged: (v) {
                        // TODO: bật/tắt automation
                      },
                      activeThumbColor: Colors.white,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ===== TOPIC =====
              _topicCard(
                icon: Icons.delete_outline,
                title: "Quản lý rác thải",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TrashScreen()),
                  );
                },
              ),

              _topicCard(
                icon: Icons.water,
                title: "Giám sát nguồn nước",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WaterLoadingScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ===== QUICK BUTTON =====
  Widget _quickBtn(IconData icon, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
              ],
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 6),
          Text(text, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  // ===== TOPIC CARD =====
  Widget _topicCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Colors.blue),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
