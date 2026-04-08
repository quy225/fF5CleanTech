//DONE

import 'package:flutter/material.dart';

const _kBrown = Color(0xFF7B4A2F);

class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key, required this.onRequestOtp});

  final ValueChanged<String> onRequestOtp;

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final _phoneCtrl = TextEditingController(text: '0123344667');
  bool _accepted = true;

  void _submit() {
    widget.onRequestOtp(_phoneCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 20),

            // 🔥 IMAGE FIGMA
            Center(
              child: Image.asset(
                'assets/images/information.png',
                height: 300,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 30),

            const Text('Số điện thoại', style: TextStyle(fontSize: 14)),

            const SizedBox(height: 8),

            // 🔥 INPUT GIỐNG FIGMA (2 PHẦN)
            Container(
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black54),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      border: Border(right: BorderSide(color: Colors.black54)),
                    ),
                    child: const Text("+84"),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _phoneCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Số điện thoại *',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔥 CHECKBOX
            Row(
              children: [
                Checkbox(
                  value: _accepted,
                  onChanged: (v) {
                    setState(() => _accepted = v ?? false);
                  },
                ),
                const Expanded(
                  child: Text(
                    'Tôi đồng ý với các Điều khoản của dịch vụ',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🔥 BUTTON
            SizedBox(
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
                  'Gửi mã xác thực',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 🔥 DIVIDER
            Row(
              children: const [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    'Hoặc đăng nhập với',
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                ),
                Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 20),

            // 🔥 SOCIAL
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _socialButton('f'),
                const SizedBox(width: 20),
                _socialButton('G+'),
              ],
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'Bạn đã là thành viên? Bạn có thể\nĐăng nhập bằng mật khẩu',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialButton(String text) {
    return Container(
      width: 55,
      height: 55,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
