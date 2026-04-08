//DONE
import 'package:flutter/material.dart';

import 'question_screen.dart';

const _kBrown = Color(0xFF7B4A2F);

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({
    super.key,
    required this.phone,
    required this.onBack,
    required this.onVerified,
  });

  final String phone;
  final VoidCallback onBack;
  final VoidCallback onVerified;

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  Widget _otpBox(int index) {
    return SizedBox(
      width: 60,
      height: 60,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onChanged: (v) => _onChanged(index, v),
      ),
    );
  }

  void _submit() {
    widget.onVerified();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 10),

              // 🔥 HEADER
              Row(
                children: [
                  IconButton(
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Expanded(
                    child: Text(
                      'Xác thực',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 26,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),

              const SizedBox(height: 10),

              // 🔥 IMAGE (GIỐNG LOGIN)
              Image.asset('assets/images/information.png', height: 300),

              const SizedBox(height: 16),

              const Text(
                'Nhập mã xác thực',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),

              const SizedBox(height: 6),

              const Text(
                'Mã xác thực đã gửi đến số điện thoại',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),

              const SizedBox(height: 2),

              Text(
                widget.phone,
                style: const TextStyle(
                  fontSize: 24,
                  color: Color(0xFFB05A2B),
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 OTP BOX
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (i) => _otpBox(i)),
              ),

              const SizedBox(height: 16),

              const Text(
                'Gửi lại mã xác thực',
                style: TextStyle(color: Color(0xFFB8B8B8), fontSize: 18),
              ),

              const Spacer(),

              // 🔥 BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const QuestionScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kBrown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Tiếp tục',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
