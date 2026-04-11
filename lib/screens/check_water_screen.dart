import 'package:flutter/material.dart';

import 'sample_result_screen.dart';

class CheckWaterScreen extends StatefulWidget {
  const CheckWaterScreen({super.key});

  @override
  State<CheckWaterScreen> createState() => _CheckWaterScreenState();
}

class _CheckWaterScreenState extends State<CheckWaterScreen>
    with TickerProviderStateMixin {
  late AnimationController pulseController;
  late AnimationController fadeController;
  late AnimationController buttonController;

  late Animation<double> pulseAnim;
  late Animation<double> fadeAnim;
  late Animation<double> buttonAnim;

  @override
  void initState() {
    super.initState();

    // Pulse nhẹ
    pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    pulseAnim = Tween<double>(begin: 1, end: 1.05).animate(
      CurvedAnimation(parent: pulseController, curve: Curves.easeInOut),
    );

    // Fade màn hình
    fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    fadeAnim = CurvedAnimation(parent: fadeController, curve: Curves.easeOut);

    // Button nhẹ nhàng (không bounce)
    buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    buttonAnim = CurvedAnimation(
      parent: buttonController,
      curve: Curves.easeOut,
    );

    fadeController.forward();

    Future.delayed(const Duration(milliseconds: 300), () {
      buttonController.forward();
    });
  }

  @override
  void dispose() {
    pulseController.dispose();
    fadeController.dispose();
    buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: FadeTransition(
          opacity: fadeAnim,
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
                        "Kiểm tra mẫu nước",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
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

              // CIRCLE (pulse nhẹ)
              Center(
                child: AnimatedBuilder(
                  animation: pulseController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: pulseAnim.value,
                      child: child,
                    );
                  },
                  child: Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: const Center(
                      child: Icon(Icons.camera_alt, size: 30),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 80),

              // BUTTON (scale nhẹ)
              ScaleTransition(
                scale: buttonAnim,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SampleResultScreen(),
                      ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
