//DONE
import 'package:flutter/material.dart';

import 'add_trash_screen.dart';
import 'metal_screen.dart';
import 'plastic_screen.dart';

class TrashClassifyScreen extends StatelessWidget {
  const TrashClassifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          // 🔥 HEADER
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            color: const Color(0xFF2D8CF0),
            child: SafeArea(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Phân loại rác thải",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 GRID
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1,
              children: [
                _item("assets/images/chainhua.png", "Nhựa", context),
                _item("assets/images/kimloai.png", "Kim Loại", context),
                _item("assets/images/giay.png", "Giấy", context),
                _item("assets/images/huuco.png", "Hữu cơ", context),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 BUTTON 1
          _bigButton(text: "Rác thải khác", image: "assets/images/rackhac.png"),

          const SizedBox(height: 12),

          // 🔥 BUTTON 2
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

  // 🔥 ITEM GRID
  Widget _item(String img, String text, BuildContext context) {
    return GestureDetector(
      onTap: () {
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
      },
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              img,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(text),
        ],
      ),
    );
  }

  // 🔥 BUTTON LỚN
  Widget _bigButton({
    required String text,
    required String image,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF2D8CF0),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 26, backgroundImage: AssetImage(image)),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
