import 'package:flutter/material.dart';

import '../screens/onboarding_screen.dart';
import '../screens/phone_auth_screen.dart';
import '../screens/verify_code_screen.dart';

enum _PreStep { onboarding, phoneAuth, verify }

/// Luồng khởi động theo ảnh cụm: 3 loading -> login phone -> verify -> home.
class PreLoginFlow extends StatefulWidget {
  const PreLoginFlow({super.key, required this.onLoggedIn});

  final ValueChanged<String> onLoggedIn;

  @override
  State<PreLoginFlow> createState() => _PreLoginFlowState();
}

class _PreLoginFlowState extends State<PreLoginFlow> {
  _PreStep _step = _PreStep.onboarding;
  String _phone = '';

  @override
  Widget build(BuildContext context) {
    return switch (_step) {
      _PreStep.onboarding => OnboardingScreen(
        onFinished: () => setState(() => _step = _PreStep.phoneAuth),
      ),
      _PreStep.phoneAuth => PhoneAuthScreen(
        onRequestOtp: (phone) {
          setState(() {
            _phone = phone;
            _step = _PreStep.verify;
          });
        },
      ),
      _PreStep.verify => VerifyCodeScreen(
        phone: _phone,
        onBack: () => setState(() => _step = _PreStep.phoneAuth),
        onVerified: () => widget.onLoggedIn('ngan'),
      ),
    };
  }
}
