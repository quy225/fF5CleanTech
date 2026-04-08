import 'package:flutter/material.dart';

import 'water_screen.dart';

class SearchByImageScreen extends StatelessWidget {
  const SearchByImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 90,
              decoration: const BoxDecoration(
                color: Color(0xFF2D8CF0),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Text(
                      "Tìm kiếm trạm nước\nbằng hình ảnh",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 16,
                    top: 30,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 120),

            // CIRCLE
            Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: const Center(
                child: Icon(Icons.camera_alt, size: 80, color: Colors.green),
              ),
            ),

            const SizedBox(height: 80),

            // BUTTON
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WaterScreen()),
                );
              },
              child: Container(
                width: 160,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF2D8CF0),
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Tìm kiếm",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
