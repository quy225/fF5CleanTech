import 'package:flutter/material.dart';

import 'contact_screen.dart';
import 'direction_screen.dart';

class CollectionPointDetailScreen extends StatefulWidget {
  const CollectionPointDetailScreen({super.key});

  @override
  State<CollectionPointDetailScreen> createState() =>
      _CollectionPointDetailScreenState();
}

class _CollectionPointDetailScreenState
    extends State<CollectionPointDetailScreen>
    with SingleTickerProviderStateMixin {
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

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          // ===== HEADER FIX CENTER =====
          Container(
            height: 100,
            color: const Color(0xFF2D8CF0),
            child: SafeArea(
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  const Center(
                    child: Text(
                      "Điểm thu gom rác",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: FadeTransition(
                opacity: fade,
                child: Column(
                  children: [
                    // ===== IMAGE + ICON =====
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        AnimatedScale(
                          scale: fade.value,
                          duration: const Duration(milliseconds: 800),
                          child: Container(
                            margin: const EdgeInsets.all(16),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                "assets/images/thurac.png",
                                height: 260,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 0,
                          child: ScaleTransition(
                            scale: Tween(
                              begin: 0.5,
                              end: 1.0,
                            ).animate(controller),
                            child: GestureDetector(
                              onTap: () {
                                // 🔥 automation effect
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Thông tin điểm thu gom"),
                                  ),
                                );
                              },
                              child: const CircleAvatar(
                                radius: 40,
                                backgroundColor: Colors.white,
                                child: CircleAvatar(
                                  radius: 36,
                                  backgroundColor: Color(0xFF2D8CF0),
                                  child: Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ===== CONTENT =====
                    SlideTransition(
                      position: Tween(
                        begin: const Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(controller),
                      child: Column(
                        children: const [
                          Text(
                            "Trạm Nguyễn Văn Linh",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text("Nhận: Nhựa, kim loại, giấy"),
                          SizedBox(height: 6),
                          Text("7:00 - 19:00"),
                          SizedBox(height: 6),
                          Text("Cách 1.2 Km"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ===== BUTTON =====
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: _btn("Chỉ đường", () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const DirectionScreen(),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _btn("Liên hệ", () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ContactScreen(),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== BUTTON =====
  Widget _btn(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
