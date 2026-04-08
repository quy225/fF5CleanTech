//DONE
import 'dart:async';

import 'package:flutter/material.dart';

import 'water_screen.dart';

class WaterLoadingScreen extends StatefulWidget {
  const WaterLoadingScreen({super.key});

  @override
  State<WaterLoadingScreen> createState() => _WaterLoadingScreenState();
}

class _WaterLoadingScreenState extends State<WaterLoadingScreen> {
  @override
  void initState() {
    super.initState();

    // 🔥 delay 0.5s rồi chuyển màn
    Timer(const Duration(milliseconds: 500), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WaterScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D8CF0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ICON GIỌT NƯỚC
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.2),
              ),
              child: const Icon(
                Icons.water_drop,
                size: 100,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Tìm Nước Sạch",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Trạm nước sạch cộng đồng",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
