import 'package:aestive/screens/splash.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AestiveApp());
}

class AestiveApp extends StatelessWidget {
  const AestiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aestive',
      home: const SplashScreen(),
    );
  }
}