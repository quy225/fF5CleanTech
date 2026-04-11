import 'package:flutter/material.dart';

import 'rating_success_screen.dart';

const _kBrown = Color(0xFF7B4A2F);

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int rating = 0;
  bool isLoading = false;

  final TextEditingController _ctrl = TextEditingController();

  String get ratingText {
    switch (rating) {
      case 1:
        return "Rất tệ 😡";
      case 2:
        return "Chưa tốt 😕";
      case 3:
        return "Ổn 👍";
      case 4:
        return "Tốt 😄";
      case 5:
        return "Rất tuyệt 🤩";
      default:
        return "Chọn số sao";
    }
  }

  bool get canSubmit =>
      rating > 0 && _ctrl.text.trim().isNotEmpty && !isLoading;

  void _submit() async {
    if (!canSubmit) return;

    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 1)); // fake API

    setState(() => isLoading = false);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RatingSuccessScreen()),
    );
  }

  Widget _star(int index) {
    return IconButton(
      onPressed: () {
        setState(() {
          rating = index + 1;
        });
      },
      icon: Icon(
        index < rating ? Icons.star : Icons.star_border,
        size: 30,
        color: index < rating ? Colors.orange : Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Column(
        children: [
          // ===== HEADER =====
          Stack(
            children: [
              Image.asset(
                'assets/images/bannerprofile.png',
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),

              Container(height: 220, color: Colors.black.withOpacity(0.3)),

              Positioned(
                top: 40,
                left: 10,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),

              const Positioned(
                top: 60,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Đánh giá",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ===== USER =====
          const ListTile(
            leading: CircleAvatar(),
            title: Text(
              "0812345xxx",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("Đà Nẵng"),
          ),

          // ===== INPUT =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _ctrl,
                    maxLines: 5,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: "Viết cảm nhận của bạn...",
                      border: InputBorder.none,
                    ),
                  ),

                  // 🔥 CHAR COUNT
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "${_ctrl.text.length}/200",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ===== STAR =====
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) => _star(i)),
          ),

          const SizedBox(height: 6),

          // 🔥 RATING TEXT
          Text(ratingText, style: const TextStyle(fontWeight: FontWeight.w500)),

          const Spacer(),

          // ===== BUTTON =====
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: canSubmit ? _submit : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kBrown,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Gửi đánh giá",
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
