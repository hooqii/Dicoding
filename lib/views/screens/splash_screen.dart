import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () {
        if (context.mounted) {
          Navigator.pushReplacementNamed(context, '/login');
        }
      });
    });
    return Scaffold(
      body: Center(
        child: Image.asset(
          "assets/images/pikachu_main.png",
          height: 175,
          width: 175,
        ),
      ),
    );
  }
}
