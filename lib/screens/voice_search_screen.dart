import 'package:flutter/material.dart';

class VoiceSearchScreen extends StatelessWidget {
  const VoiceSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Stack(
          children: [
            // ===== TEXT =====
            const Positioned(
              top: 20,
              left: 16,
              child: Text("Mời bạn nói", style: TextStyle(fontSize: 28)),
            ),

            // ===== CENTER MIC + WAVES =====
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // 🔥 VÒNG SÓNG (rings)
                  _waveCircle(300),
                  _waveCircle(270),
                  _waveCircle(240),
                  _waveCircle(190),

                  // 🔥 MIC BUTTON
                  Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.mic, color: Colors.white, size: 50),
                  ),
                ],
              ),
            ),

            // ===== CLOSE BUTTON =====
            Positioned(
              bottom: 30,
              right: 20,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, size: 34),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== WAVE CIRCLE =====
  Widget _waveCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.withOpacity(0.3), width: 2),
      ),
    );
  }
}
