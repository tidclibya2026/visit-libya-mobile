import 'package:flutter/material.dart';

import 'splash_screen.dart';

void main() {
  runApp(const VisitLibyaApp());
}

class VisitLibyaApp extends StatelessWidget {
  const VisitLibyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Visit Libya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123B66),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const SplashScreen(),
    );
  }
}