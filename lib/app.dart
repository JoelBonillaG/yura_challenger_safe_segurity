import 'package:flutter/material.dart';

import 'package:security_yura_app/core/theme/app_theme.dart';
import 'package:security_yura_app/features/auth/presentation/pages/login_page.dart';

class SecurityYuraApp extends StatelessWidget {
  const SecurityYuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure SAFE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}


