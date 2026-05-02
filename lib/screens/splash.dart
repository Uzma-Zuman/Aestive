import 'package:aestive/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  void _navigateToLogin() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF19305B),
      body: Center(
        child: Text(
          'Aestive',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 96,
            fontWeight: FontWeight.w400,
            color: Colors.white,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}
