//DONE

import 'package:flutter/material.dart';

import '../session.dart';
import 'loading_screen.dart';
import 'phone_auth_screen.dart';
import 'verify_code_screen.dart';

class LoadingScreenWrapper extends StatefulWidget {
  const LoadingScreenWrapper({super.key});

  @override
  State<LoadingScreenWrapper> createState() => _LoadingScreenWrapperState();
}

class _LoadingScreenWrapperState extends State<LoadingScreenWrapper> {
  bool done = false;

  @override
  Widget build(BuildContext context) {
    if (!done) {
      return LoadingScreen(
        onFinish: () {
          setState(() {
            done = true;
          });
        },
      );
    }

    return PhoneAuthScreen(
      onRequestOtp: (phone) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VerifyCodeScreen(
              phone: phone,
              onBack: () => Navigator.pop(context),

              // 🔥 FIX QUAN TRỌNG
              onVerified: () {
                sessionUsername.value = phone;
                // ❌ KHÔNG push MainShell nữa
                // main.dart sẽ tự rebuild → vào Home
              },
            ),
          ),
        );
      },
    );
  }
}
