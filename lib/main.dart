import 'package:flutter/material.dart';
import 'main_navigation.dart';

void main() {
  runApp(const SportMatchApp());
}

class SportMatchApp extends StatelessWidget {
  const SportMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SportMatch UMT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00509D)),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const MainNavigationScreen(),
    );
  }
}