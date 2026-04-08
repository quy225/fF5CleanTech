//DONE
import 'package:flutter/material.dart';

import 'main_shell.dart';

const _kBrown = Color(0xFF7B4A2F);

class RatingSuccessScreen extends StatelessWidget {
  const RatingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ICON
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black26),
              ),
              child: const Icon(Icons.check, color: Colors.green, size: 40),
            ),

            const SizedBox(height: 20),

            const Text(
              "Cảm ơn bạn đã gửi ý kiến phản hồi ...",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        MainShell(username: "0812345xxx", onLogout: () {}),
                  ),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: _kBrown),
              child: const Text(
                "Xác nhận",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
