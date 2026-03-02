import 'package:flutter/material.dart';
import 'themes/app_colors.dart';
import 'pages/login.dart';

void main() {
  runApp(const ProgresPlusApp());
}

class ProgresPlusApp extends StatelessWidget {
  const ProgresPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PROGRES PLUS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.navyBlue,
        scaffoldBackgroundColor: AppColors.beige,
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: LoginScreen(),
    );
  }
}