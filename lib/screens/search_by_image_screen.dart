import 'package:flutter/material.dart';

import 'water_screen.dart';

class SearchByImageScreen extends StatefulWidget {
  const SearchByImageScreen({super.key});

  @override
  State<SearchByImageScreen> createState() => _SearchByImageScreenState();
}

class _SearchByImageScreenState extends State<SearchByImageScreen>
    with TickerProviderStateMixin {
  bool isScanning = false;

  late AnimationController scanController;
  late AnimationController pulseController;

  @override
  void initState() {
    super.initState();

    scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    scanController.dispose();
    pulseController.dispose();
    super.dispose();
  }

  void _startScan() async {
    setState(() {
      isScanning = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const WaterScreen()),
      );
    }
  }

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

            // CIRCLE + ANIMATION
            AnimatedBuilder(
              animation: pulseController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 + pulseController.value * 0.05,
                  child: child,
                );
              },
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isScanning ? Colors.greenAccent : Colors.green,
                    width: 3,
                  ),
                ),
                child: ClipOval(
                  child: Stack(
                    children: [
                      Container(color: Colors.black87),

                      // SCAN LINE
                      if (isScanning)
                        AnimatedBuilder(
                          animation: scanController,
                          builder: (context, child) {
                            return Positioned(
                              top: scanController.value * 240,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 2,
                                color: Colors.greenAccent,
                              ),
                            );
                          },
                        ),

                      // ICON
                      if (!isScanning)
                        const Center(
                          child: Icon(
                            Icons.camera_alt,
                            size: 80,
                            color: Colors.green,
                          ),
                        ),

                      // TEXT
                      if (isScanning)
                        const Center(
                          child: Text(
                            "Đang quét...",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 80),

            // BUTTON
            GestureDetector(
              onTap: isScanning ? null : _startScan,
              child: Container(
                width: 160,
                height: 50,
                decoration: BoxDecoration(
                  color: isScanning ? Colors.grey : const Color(0xFF2D8CF0),
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,
                child: Text(
                  isScanning ? "Đang xử lý..." : "Tìm kiếm",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
