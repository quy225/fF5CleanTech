import 'package:flutter/material.dart';

import 'main_shell.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen>
    with SingleTickerProviderStateMixin {
  String? selected;

  late AnimationController _bgController;

  @override
  void initState() {
    super.initState();

    // 🔥 animation background
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);
  }

  bool get canContinue => selected != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ===== 🌄 BACKGROUND ANIMATION =====
          AnimatedBuilder(
            animation: _bgController,
            builder: (_, _) {
              return Transform.scale(
                scale: 1.1 + (_bgController.value * 0.5),
                child: SizedBox.expand(
                  child: Image.asset(
                    "assets/images/bg_question.png",
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),

          // ===== OVERLAY =====
          Container(color: Colors.black.withOpacity(0.3)),

          // ===== CONTENT =====
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(flex: 15),

                  // ===== TEXT =====
                  const Text(
                    "Bạn đang sống ở đâu?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Câu trả lời này sẽ giúp chúng tôi cung cấp thông tin phù hợp nhất.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 30),

                  // ===== OPTIONS =====
                  _option("Khu vực thành thị"),
                  const SizedBox(height: 10),
                  _option("Khu vực nông thôn"),

                  const Spacer(flex: 3),

                  // ===== BUTTON =====
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: canContinue ? 1 : 0.5,
                    child: GestureDetector(
                      onTap: canContinue
                          ? () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MainShell(
                                    username: "0812345xxx",
                                    onLogout: () {},
                                  ),
                                ),
                              );
                            }
                          : null,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 26),
                        decoration: BoxDecoration(
                          color: Colors.brown,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          "Trải nghiệm ngay",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== OPTION =====
  Widget _option(String text) {
    final isSelected = selected == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selected = text;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: isSelected ? Colors.white : Colors.grey.shade300,
              child: Icon(
                Icons.location_on,
                color: isSelected ? Colors.green : Colors.black54,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),

            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.green,
                ),
                color: isSelected ? Colors.white : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.green)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
