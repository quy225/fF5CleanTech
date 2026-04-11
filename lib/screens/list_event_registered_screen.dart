import 'dart:async';

import 'package:flutter/material.dart';

import 'creative_event_screen.dart';
import 'event_detail_screen.dart';

class ListEventRegisteredScreen extends StatefulWidget {
  const ListEventRegisteredScreen({super.key});

  @override
  State<ListEventRegisteredScreen> createState() =>
      _ListEventRegisteredScreenState();
}

class _ListEventRegisteredScreenState extends State<ListEventRegisteredScreen> {
  List<bool> visible = [];

  final events = [
    "Nhặt rác bờ biển A",
    "Nhặt rác bờ biển B",
    "Nhặt rác bờ biển C",
    "Đánh giá nguồn nước",
    "Tái chế sáng tạo",
    "Triển lãm hành trình của rác",
    "Thi vẽ tranh, viết khẩu hiệu",
  ];

  @override
  void initState() {
    super.initState();
    visible = List.generate(events.length, (_) => false);
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    for (int i = 0; i < events.length; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (!mounted) return;
      setState(() => visible[i] = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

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
                          "Sự kiện",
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

          const SizedBox(height: 12),

          // ===== LIST =====
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: events.length,
              itemBuilder: (context, index) {
                return AnimatedOpacity(
                  duration: const Duration(milliseconds: 400),
                  opacity: visible[index] ? 1 : 0,
                  child: Transform.translate(
                    offset: Offset(0, visible[index] ? 0 : 20),
                    child: _item(context, events[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ===== ITEM =====
  Widget _item(BuildContext context, String title) {
    IconData icon;
    Color iconColor;

    if (title.contains("Nhặt rác")) {
      icon = Icons.beach_access;
      iconColor = Colors.blue;
    } else if (title.contains("Đánh giá")) {
      icon = Icons.star;
      iconColor = Colors.orange;
    } else {
      icon = Icons.credit_card;
      iconColor = Colors.blue[800]!;
    }

    return StatefulBuilder(
      builder: (context, setStateItem) {
        bool pressed = false;

        return GestureDetector(
          onTapDown: (_) => setStateItem(() => pressed = true),
          onTapUp: (_) => setStateItem(() => pressed = false),
          onTapCancel: () => setStateItem(() => pressed = false),

          onTap: () {
            if (title == "Tái chế sáng tạo") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreativeEventScreen()),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EventDetailScreen(title: title),
                ),
              );
            }
          },

          child: AnimatedScale(
            scale: pressed ? 0.97 : 1,
            duration: const Duration(milliseconds: 100),
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8F8),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(icon, color: iconColor, size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.red,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
