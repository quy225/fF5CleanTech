//DONE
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
  final TextEditingController _ctrl = TextEditingController();

  void _submit() {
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
        size: 28,
        color: Colors.black,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // 🔥 HEADER
          Stack(
            children: [
              Image.asset(
                'assets/images/bannerprofile.png',
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
              ),

              Positioned(
                top: 40,
                left: 10,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
              ),

              const Positioned(
                top: 50,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Đánh giá",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // 🔥 USER INFO
          const ListTile(
            leading: CircleAvatar(),
            title: Text(
              "0812345xxx",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.location_on, size: 18, color: Colors.red),
                SizedBox(width: 8),
                Text("Quận Hải Châu, Đà Nẵng"),
              ],
            ),
          ),

          // 🔥 TEXT BOX
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 280,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black26),
                color: Colors.white,
              ),
              child: TextField(
                controller: _ctrl,
                maxLines: null,
                decoration: const InputDecoration(
                  labelText: "Nhập đánh giá",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 🔥 STARS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) => _star(i)),
          ),

          const Spacer(),

          // 🔥 BUTTON
          Padding(
            padding: const EdgeInsets.all(26),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kBrown,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Gửi",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
