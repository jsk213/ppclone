import 'dart:async';
import 'package:flutter/material.dart';
import '../main.dart'; // HomeContainer est dans main.dart

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeContainer()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0070BA),
      body: Center(
        child: Image(
          image: AssetImage('assets/icons/paypal_logo_white.png'),
          width: 120,
        ),
      ),
    );
  }
}
