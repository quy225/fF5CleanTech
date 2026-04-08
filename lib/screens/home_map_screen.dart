//còm 1 chức năng

import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/water_source_review_screen.dart';

import 'list_event_registered_screen.dart';
import 'trash_screen.dart';
import 'water_loading_screen.dart'; // ✅ đã có

class HomeMapScreen extends StatelessWidget {
  const HomeMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 🔥 HEADER
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                child: Image.asset(
                  'assets/images/homebanner.png',
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 26),

              // 🔥 USER CARD
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white, size: 48),
                    ),
                    const SizedBox(width: 12),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "0812345xxx",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "0812345678",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // 🔥 ICON GRID
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _iconBox(Icons.speed, context),
                    _iconBox(Icons.group, context),
                    _iconBox(Icons.calendar_today, context),
                    _iconBox(Icons.credit_card, context),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Topics:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 🔥 TOPIC BUTTONS
              _topicButton("Rác thải", context),
              _topicButton("Nước", context), // 👉 đã xử lý bên dưới

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 ICON BOX
  Widget _iconBox(IconData icon, BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 👉 ICON SPEED
        if (icon == Icons.speed) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const WaterSourceReviewScreen(), // hoặc màn bạn muốn
            ),
          );
        }
        // 👉 ICON CREDIT CARD (giữ nguyên)
        else if (icon == Icons.credit_card) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ListEventRegisteredScreen(),
            ),
          );
        }
      },
      child: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6),
          ],
        ),
        child: Icon(icon, size: 26),
      ),
    );
  }

  // 🔥 TOPIC BUTTON
  Widget _topicButton(String text, BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (text == "Rác thải") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TrashScreen()),
          );
        }
        // ✅ THÊM MỚI: NƯỚC → LOADING → WATER SCREEN
        else if (text == "Nước") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const WaterLoadingScreen()),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade300),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
