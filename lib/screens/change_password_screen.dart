//DONE

import 'package:flutter/material.dart';

const _kBrown = Color(0xFF7B4A2F);

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  bool show1 = false;
  bool show2 = false;
  bool show3 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // 🔥 HEADER
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Image.asset(
                  'assets/images/bannerprofile.png',
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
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
                    "Đổi mật khẩu",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 🔥 FORM
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
                _field(
                  label: "Mật khẩu hiện tại",
                  obscure: !show1,
                  toggle: () => setState(() => show1 = !show1),
                ),
                const SizedBox(height: 16),

                _field(
                  label: "Mật khẩu mới",
                  obscure: !show2,
                  toggle: () => setState(() => show2 = !show2),
                ),
                const SizedBox(height: 16),

                _field(
                  label: "Nhập lại mật khẩu",
                  obscure: !show3,
                  toggle: () => setState(() => show3 = !show3),
                ),
              ],
            ),
          ),

          const Spacer(),

          // 🔥 BUTTON
          Padding(
            padding: const EdgeInsets.all(36),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // demo quay lại
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kBrown,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Xác nhận",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 FIELD GIỐNG FIGMA
  Widget _field({
    required String label,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 6),

        Container(
          height: 55,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.black26, // 🔥 giống figma (viền nhẹ)
            ),
            color: Colors.white, // 🔥 nền trắng (không xanh)
          ),
          child: Row(
            children: [
              // 🔥 ICON TRÁI
              Container(
                width: 50,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  border: Border(right: BorderSide(color: Colors.black26)),
                ),
                child: const Icon(Icons.lock, color: Colors.black54),
              ),

              // 🔥 INPUT
              Expanded(
                child: TextField(
                  obscureText: obscure,
                  decoration: const InputDecoration(
                    hintText: '********',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),

              // 🔥 ICON MẮT
              IconButton(
                onPressed: toggle,
                icon: Icon(
                  obscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
