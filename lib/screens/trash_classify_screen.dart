import 'package:flutter/material.dart';

import 'add_trash_screen.dart';
import 'metal_screen.dart';
import 'plastic_screen.dart';

class TrashClassifyScreen extends StatefulWidget {
  const TrashClassifyScreen({super.key});

  @override
  State<TrashClassifyScreen> createState() => _TrashClassifyScreenState();
}

class _TrashClassifyScreenState extends State<TrashClassifyScreen>
    with SingleTickerProviderStateMixin {
  String selected = "";

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  final items = [
    {"img": "assets/images/chainhua.png", "name": "Nhựa"},
    {"img": "assets/images/kimloai.png", "name": "Kim Loại"},
    {"img": "assets/images/giay.png", "name": "Giấy"},
    {"img": "assets/images/huuco.png", "name": "Hữu cơ"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Text(
                    "Phân loại rác",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ===== GRID =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1,
              ),
              itemBuilder: (_, i) {
                final item = items[i];

                final animation = CurvedAnimation(
                  parent: controller,
                  curve: Interval(i * 0.1, 1, curve: Curves.easeOut),
                );

                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: animation,
                    child: _item(item["img"]!, item["name"]!),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // ===== BUTTON =====
          _bigButton(text: "Rác thải khác", image: "assets/images/rackhac.png"),

          const SizedBox(height: 12),

          _bigButton(
            text: "Thêm rác đã phân loại",
            image: "assets/images/themrac.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddTrashScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  // ===== GRID ITEM =====
  Widget _item(String img, String text) {
    final isSelected = selected == text;

    return GestureDetector(
      onTap: () {
        setState(() => selected = text);

        Future.delayed(const Duration(milliseconds: 200), () {
          if (text == "Nhựa") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlasticScreen()),
            );
          } else if (text == "Kim Loại") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MetalScreen()),
            );
          }
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[50] : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              blurRadius: isSelected ? 12 : 6,
              color: Colors.black.withOpacity(0.08),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.1 : 1,
              duration: const Duration(milliseconds: 200),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  img,
                  height: 90,
                  width: 90,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              text,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== BIG BUTTON =====
  Widget _bigButton({
    required String text,
    required String image,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(blurRadius: 10, color: Colors.blue.withOpacity(0.3)),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 24, backgroundImage: AssetImage(image)),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
