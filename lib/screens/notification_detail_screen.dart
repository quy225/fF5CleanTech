//DONE
import 'package:flutter/material.dart';

class NotificationDetailScreen extends StatelessWidget {
  const NotificationDetailScreen({super.key});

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
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SafeArea(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      "Chi tiết thông báo",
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

          const SizedBox(height: 16),

          // 🔥 CONTENT
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8F8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Figma ipsum stroke overflow link scale italic effect pixel pixel bold slice ipsum frame union frame prototype font invite stroke inspect clip scrolling scale distribute ellipse inspect polygon hand move group draft object rectangle figjam move subtract line bullet main",
                      style: TextStyle(height: 1.5),
                    ),

                    const SizedBox(height: 16),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        "assets/images/homebanner.png",
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "bullet comment figma shadow resizing create underline vector shadow italic.\n\nFigma ipsum stroke overflow link scale italic effect pixel pixel bold slice ipsum frame union frame prototype font invite stroke inspect clip scrolling scale distribute ellipse inspect polygon hand move group draft object rectangle figjam move subtract line bullet main bullet comment figma shadow resizi",
                      style: TextStyle(height: 1.5),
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
}
