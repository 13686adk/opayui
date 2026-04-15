import 'package:flutter/material.dart';

import 'constants/app_theme.dart';
import 'screens/auth/fingerprint_login_screen.dart';

void main() {
  runApp(const OPayUiApp());
}

class OPayUiApp extends StatelessWidget {
  const OPayUiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OPay UI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const FingerprintLoginScreen(),
    );
  }
}
