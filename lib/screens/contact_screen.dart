//DONE
import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],

      // ===== APPBAR =====
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Đang liên hệ...",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),

      // ===== BODY =====
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ===== AVATAR =====
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF2D8CF0), Color(0xFF36CFC9)],
              ),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10),
              ],
            ),
            child: const Center(
              child: Icon(Icons.delete_outline, color: Colors.white, size: 60),
            ),
          ),

          const SizedBox(height: 180),

          // ===== BUTTONS =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // MUTE
                _buildActionButton(
                  icon: Icons.mic_off,
                  onTap: () {
                    // TODO: tắt mic
                  },
                ),

                // CALL
                _buildActionButton(
                  icon: Icons.phone,
                  onTap: () {
                    // TODO: gọi điện thật
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== BUTTON WIDGET =====
  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      width: 120,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 6),
        ],
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, size: 28, color: Colors.black87),
      ),
    );
  }
}
