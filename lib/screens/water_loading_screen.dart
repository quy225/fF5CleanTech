import 'dart:async';

import 'package:flutter/material.dart';

import 'water_screen.dart';

class WaterLoadingScreen extends StatefulWidget {
  const WaterLoadingScreen({super.key});

  @override
  State<WaterLoadingScreen> createState() => _WaterLoadingScreenState();
}

class _WaterLoadingScreenState extends State<WaterLoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController pulseController;
  late AnimationController rippleController;
  late AnimationController textController;
  late AnimationController fadeController;

  late Animation<double> scaleAnim;
  late Animation<double> rippleAnim;
  late Animation<double> fadeText;
  late Animation<double> fadeWhite;

  int dots = 0;

  @override
  void initState() {
    super.initState();

    // ===== PULSE =====
    pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    scaleAnim = Tween(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: pulseController, curve: Curves.easeInOut),
    );

    // ===== RIPPLE =====
    rippleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    rippleAnim = Tween(begin: 0.8, end: 2.0).animate(rippleController);

    // ===== TEXT =====
    textController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..forward();

    fadeText = Tween(begin: 0.0, end: 1.0).animate(textController);

    // ===== FADE WHITE =====
    fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    fadeWhite = Tween(begin: 0.0, end: 1.0).animate(fadeController);

    // ===== DOTS =====
    Timer.periodic(const Duration(milliseconds: 400), (timer) {
      if (!mounted) return;
      setState(() {
        dots = (dots + 1) % 4;
      });
    });

    // ===== TIMELINE =====
    Future.delayed(const Duration(milliseconds: 1400), () {
      fadeController.forward(); // bắt đầu fade trắng
    });

    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, _, _) => const WaterScreen(),
          transitionDuration: Duration.zero,
        ),
      );
    });
  }

  @override
  void dispose() {
    pulseController.dispose();
    rippleController.dispose();
    textController.dispose();
    fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ===== BACKGROUND =====
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2D8CF0), Color(0xFF36CFC9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // ===== CONTENT =====
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: rippleController,
                  builder: (context, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 220 * rippleAnim.value,
                          height: 220 * rippleAnim.value,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(
                              (1 - rippleAnim.value / 2) * 0.2,
                            ),
                          ),
                        ),

                        ScaleTransition(
                          scale: scaleAnim,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.2),
                            ),
                            child: const Icon(
                              Icons.water_drop,
                              size: 90,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 40),

                FadeTransition(
                  opacity: fadeText,
                  child: const Text(
                    "Tìm Nước Sạch",
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                FadeTransition(
                  opacity: fadeText,
                  child: Text(
                    "Đang tìm kiếm${"." * dots}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),

          // ===== WHITE FADE =====
          FadeTransition(
            opacity: fadeWhite,
            child: Container(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
