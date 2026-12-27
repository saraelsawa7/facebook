import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/logo.dart';
import 'login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const Spacer(),

          const Center(
            child: FacebookLogo(size: 90),
          ),

          const Spacer(),

          const Text(
            'From',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            '∞ Meta',
            style: TextStyle(
              color: Color(0xFF1877F2),
              fontSize: 25,
            ),
          ),

          const SizedBox(height: 35),
        ],
      ),
    );
  }
}
