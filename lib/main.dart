import 'package:flutter/material.dart';
import 'screens/landing_page.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const GemGleamApp());
}

class GemGleamApp extends StatelessWidget {
  const GemGleamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GemGleam',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          background: AppColors.background,
        ),
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
}
