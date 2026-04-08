//DONE
import 'package:flutter/material.dart';

import 'plastic_detail_screen.dart';

class PlasticScreen extends StatelessWidget {
  const PlasticScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          _header(context, "Nhựa"),

          const SizedBox(height: 40),

          _item(context, "PET (Mã 1)", "Chai nước", Icons.local_drink),
          _item(context, "PP (Mã 5)", "Hộp thực phẩm", Icons.inventory),
          _item(context, "PS (Mã 6)", "Hộp xốp", Icons.all_inbox),
          _item(context, "Khác", "Túi ni lông", Icons.shopping_bag),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, String title) {
    return Container(
      height: 100,
      color: const Color(0xFF2D8CF0),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, String title, String sub, IconData icon) {
    return GestureDetector(
      onTap: () {
        if (title.contains("PET")) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PlasticDetailScreen()),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2D8CF0), Color(0xFF4DA3FF)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(sub, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            Icon(icon, color: Colors.white, size: 36),
          ],
        ),
      ),
    );
  }
}
