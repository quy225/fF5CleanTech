import 'package:flutter/material.dart';

const _kBrown = Color(0xFF7B4A2F);

class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key, required this.onRequestOtp});

  final ValueChanged<String> onRequestOtp;

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen>
    with SingleTickerProviderStateMixin {
  final _phoneCtrl = TextEditingController(text: '');
  bool _accepted = true;

  late AnimationController floatController;
  late Animation<double> floatAnim;

  @override
  void initState() {
    super.initState();

    floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    floatAnim = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(parent: floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    floatController.dispose();
    super.dispose();
  }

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

            // 🌍 FLOATING EARTH
            Center(
              child: AnimatedBuilder(
                animation: floatAnim,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, floatAnim.value),
                    child: child,
                  );
                },
                child: Image.asset(
                  'assets/images/information.png',
                  height: 260,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TITLE
            const SizedBox(height: 20),

            const Text(
              'Số điện thoại',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),

            const SizedBox(height: 6),

            // 🔥 INPUT ĐẸP HƠN
            Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.05),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    alignment: Alignment.center,
                    child: const Text(
                      "+84",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Container(width: 1, height: 30, color: Colors.grey[300]),
                  Expanded(
                    child: TextField(
                      controller: _phoneCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Nhập số điện thoại',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // CHECKBOX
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
                    'Tôi đồng ý với điều khoản dịch vụ',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🔥 BUTTON ĐẸP HƠN
            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kBrown,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Gửi mã xác thực',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 🔥 DIVIDER FIX
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    'Hoặc đăng nhập với',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 20),

            // SOCIAL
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
                'Bạn đã là thành viên?\nĐăng nhập bằng mật khẩu',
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(blurRadius: 8, color: Colors.black.withOpacity(0.05)),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
