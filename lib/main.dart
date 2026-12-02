import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'features/auth/login_screen.dart';

void main() {
  runApp(const SurgamPartnerApp());
}

class SurgamPartnerApp extends StatelessWidget {
  const SurgamPartnerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Surgam Capital Partner',
      debugShowCheckedModeBanner: false,
      theme: SurgamTheme.light,
      home: const LoginScreen(),
    );
  }
}
