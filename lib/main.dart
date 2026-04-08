import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/loading_screen_wrapper.dart';
// 👈 THÊM
import 'screens/main_shell.dart';
import 'session.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const NguonNuocApp());
}

class NguonNuocApp extends StatelessWidget {
  const NguonNuocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: sessionUsername,
      builder: (context, user, _) {
        return MaterialApp(
          title: 'Tìm Nước Sạch',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),

          // 👇 QUAN TRỌNG
          home: user == null
              ? LoadingScreenWrapper() // ❗ bỏ const
              : MainShell(
                  username: user,
                  onLogout: () => sessionUsername.value = null,
                ),
        );
      },
    );
  }
}
