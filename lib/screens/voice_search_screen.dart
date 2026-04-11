import 'package:flutter/material.dart';

class VoiceSearchScreen extends StatefulWidget {
  const VoiceSearchScreen({super.key});

  @override
  State<VoiceSearchScreen> createState() => _VoiceSearchScreenState();
}

class _VoiceSearchScreenState extends State<VoiceSearchScreen>
    with TickerProviderStateMixin {
  bool isListening = false;

  late AnimationController waveController;

  @override
  @override
  void initState() {
    super.initState();

    waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _startListening(); // 🔥 AUTO chạy ngay khi mở màn
  }

  @override
  void dispose() {
    waveController.dispose();
    super.dispose();
  }

  void _startListening() {
    setState(() {
      isListening = true;
    });

    waveController.repeat();

    // ❌ KHÔNG delay + không pop nữa
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Stack(
          children: [
            // ===== TEXT =====
            Positioned(
              top: 20,
              left: 16,
              child: Text(
                isListening ? "Đang nghe..." : "Mời bạn nói",
                style: const TextStyle(fontSize: 28),
              ),
            ),

            // ===== CENTER =====
            Center(
              child: AnimatedBuilder(
                animation: waveController,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      _wave(300, 0),
                      _wave(250, 0.3),
                      _wave(200, 0.6),

                      // MIC
                      GestureDetector(
                        onTap: isListening ? null : _startListening,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: isListening ? Colors.redAccent : Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.mic,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // ===== CLOSE =====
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

  // 🔥 wave animation
  Widget _wave(double size, double delay) {
    double value = waveController.value;

    double animationValue = (value + delay) % 1;

    return Opacity(
      opacity: (1 - animationValue),
      child: Transform.scale(
        scale: 1 + animationValue * 1.2,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.red.withOpacity(0.4), width: 2),
          ),
        ),
      ),
    );
  }
}
