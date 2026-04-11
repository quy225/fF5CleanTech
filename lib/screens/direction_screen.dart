import 'dart:async';

import 'package:flutter/material.dart';

class DirectionScreen extends StatefulWidget {
  const DirectionScreen({super.key});

  @override
  State<DirectionScreen> createState() => _DirectionScreenState();
}

class _DirectionScreenState extends State<DirectionScreen>
    with SingleTickerProviderStateMixin {
  Offset marker = const Offset(160, 140);
  double scale = 1;

  bool loading = false;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _simulateAction() async {
    setState(() => loading = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => loading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Đang mở chỉ đường...")));
  }

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Điểm thu gom rác",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // ===== MAP =====
          FadeTransition(
            opacity: fade,
            child: Container(
              margin: const EdgeInsets.all(10),
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              clipBehavior: Clip.hardEdge,
              child: GestureDetector(
                onTapDown: (d) {
                  setState(() {
                    marker = d.localPosition;
                  });
                },
                onDoubleTap: () {
                  setState(() {
                    scale = scale == 1 ? 2 : 1;
                  });
                },
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 5,
                  child: AnimatedScale(
                    scale: scale,
                    duration: const Duration(milliseconds: 300),
                    child: Stack(
                      children: [
                        Image.asset(
                          "assets/images/point_map.png",
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        // 📍 MARKER
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 300),
                          left: marker.dx - 15,
                          top: marker.dy - 30,
                          child: ScaleTransition(
                            scale: Tween(
                              begin: 0.7,
                              end: 1.0,
                            ).animate(controller),
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 32,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ===== INFO =====
          // ===== INFO CARD XỊN =====
          SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.3),
              end: Offset.zero,
            ).animate(controller),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.06),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== TITLE + RATING =====
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "Trạm Nguyễn Văn Linh",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Row(
                        children: List.generate(
                          5,
                          (i) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // ===== TYPE TAG =====
                  Wrap(
                    spacing: 8,
                    children: [_chip("Nhựa"), _chip("Kim loại"), _chip("Giấy")],
                  ),

                  const SizedBox(height: 14),

                  // ===== INFO ROW =====
                  Row(
                    children: const [
                      Icon(Icons.access_time, size: 18, color: Colors.blue),
                      SizedBox(width: 6),
                      Text("7:00 - 19:00"),
                      SizedBox(width: 10),
                      Text("• Đang mở", style: TextStyle(color: Colors.green)),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: const [
                      Icon(Icons.location_on, size: 18, color: Colors.red),
                      SizedBox(width: 6),
                      Text("Cách bạn 1.2 Km"),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // ===== EXTRA INFO =====
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.info, color: Colors.blue),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Trạm hoạt động ổn định, tiếp nhận nhiều loại rác tái chế.",
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          // ===== BUTTON =====
          Padding(
            padding: const EdgeInsets.all(20),
            child: GestureDetector(
              onTap: loading ? null : _simulateAction,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Xem",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }
}
