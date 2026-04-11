import 'dart:async';

import 'package:flutter/material.dart';

import 'submit_event_screen.dart';

class CreativeEventScreen extends StatefulWidget {
  const CreativeEventScreen({super.key});

  @override
  State<CreativeEventScreen> createState() => _CreativeEventScreenState();
}

class _CreativeEventScreenState extends State<CreativeEventScreen> {
  List<bool> visible = [false, false, false];

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    for (int i = 0; i < visible.length; i++) {
      await Future.delayed(const Duration(milliseconds: 200));
      if (!mounted) return;
      setState(() => visible[i] = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: Column(
        children: [
          // ===== HEADER =====
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                child: Image.asset(
                  "assets/images/bannerprofile.png",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Tái chế sáng tạo",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ===== CONTENT =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE3DF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.credit_card, color: Colors.blue),

                    const SizedBox(height: 16),

                    _animatedItem(
                      visible[0],
                      _row(
                        icon: Icons.location_on,
                        title: "Thể thức cuộc thi",
                        content: "Online\nThí sinh gửi ảnh chụp kèm tên,...",
                      ),
                    ),

                    const SizedBox(height: 12),

                    _animatedItem(
                      visible[1],
                      _row(
                        icon: Icons.access_time,
                        title: "Thời gian:",
                        content:
                            "• Phát động: 17/4/2025\n• Nộp sản phẩm: 17/5/2025\n• Chấm điểm – Triển lãm – Trao giải: 30/5/2025",
                      ),
                    ),

                    const SizedBox(height: 12),

                    _animatedItem(
                      visible[2],
                      _row(
                        icon: Icons.campaign,
                        title: "Mục đích:",
                        content:
                            "Khuyến khích học sinh/sinh viên sử dụng rác thải tái chế...",
                      ),
                    ),

                    const Spacer(),

                    // ===== BUTTON =====
                    _animatedButton(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== ITEM ANIMATION =====
  Widget _animatedItem(bool show, Widget child) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: show ? 1 : 0,
      child: Transform.translate(
        offset: Offset(0, show ? 0 : 20),
        child: child,
      ),
    );
  }

  // ===== BUTTON ANIMATION =====
  Widget _animatedButton() {
    return StatefulBuilder(
      builder: (context, setStateBtn) {
        bool pressed = false;

        return Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTapDown: (_) => setStateBtn(() => pressed = true),
            onTapUp: (_) => setStateBtn(() => pressed = false),
            onTapCancel: () => setStateBtn(() => pressed = false),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SubmitEventScreen()),
              );
            },

            child: AnimatedScale(
              scale: pressed ? 0.95 : 1,
              duration: const Duration(milliseconds: 100),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF7B4A2F),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "Gửi bài dự thi",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ===== ROW ITEM =====
  Widget _row({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(content),
            ],
          ),
        ),
      ],
    );
  }
}
