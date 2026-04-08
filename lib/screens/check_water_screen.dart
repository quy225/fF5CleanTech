import 'package:flutter/material.dart';

import 'sample_result_screen.dart';

class CheckWaterScreen extends StatelessWidget {
  const CheckWaterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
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
                      "Kiểm tra mẫu nước",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // NÚT X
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

            // ===== VÒNG TRÒN =====
            Center(
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.green, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.camera_alt, size: 30, color: Colors.black),
                ),
              ),
            ),

            const SizedBox(height: 80),

            // ===== BUTTON =====
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SampleResultScreen()),
                );
              },
              child: Container(
                width: 200,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFF2D8CF0),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Kiểm tra",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
