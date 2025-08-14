import 'dart:async';
import 'package:flutter/material.dart';

import 'home_page.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
        const Duration(seconds: 2),
        () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => const HomePage(
                      title: 'MathS2',
                    ))));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: const Color(0xFF3498DB),
        child: Center(
            child: FractionallySizedBox(
          widthFactor: 0.5,
          heightFactor: 0.5,
          child: Image.asset('assets/mathS2.svg', scale: 0.1),
        )));
  }
}

