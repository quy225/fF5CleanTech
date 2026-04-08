//DONE
import 'package:flutter/material.dart';

class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 🔥 HEADER
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
                const Expanded(
                  child: Text(
                    "Bài viết của tôi",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),

            const SizedBox(height: 10),

            // 🔥 FILTER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _FilterBtn("Tất cả", true),
                _FilterBtn("Biển", false),
                _FilterBtn("Lọc nước", false),
              ],
            ),

            const SizedBox(height: 40),

            // 🔥 EMPTY TEXT
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 70),
              child: Text(
                "Bạn chưa có bài viết nào trên Cộng đồng.  Chọn Đăng bài viết cộng đồng để tạo bài viết mới của bạn nhé",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔥 FILTER BUTTON
class _FilterBtn extends StatelessWidget {
  final String text;
  final bool active;

  const _FilterBtn(this.text, this.active);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.blue : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: active ? Colors.white : Colors.black),
      ),
    );
  }
}
