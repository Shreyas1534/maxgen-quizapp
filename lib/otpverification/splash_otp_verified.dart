import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'dart:async';
import 'package:get/get.dart';

class SplashOtpVerifiedScreen extends StatefulWidget {
  const SplashOtpVerifiedScreen({super.key});

  @override
  State<SplashOtpVerifiedScreen> createState() =>
      _SplashOtpVerifiedScreenState();
}

class _SplashOtpVerifiedScreenState extends State<SplashOtpVerifiedScreen> {
  final int splashDurationInSeconds = 3;
  final String lottieAssetPath = 'assets/success.json';

  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: splashDurationInSeconds), () {
      /// 🔥 IMPORTANT — GetX navigation (loads binding automatically)
      Get.offNamed('/profile');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Lottie.asset(
              lottieAssetPath,
              width: 300,
              height: 300,
              repeat: false,
            ),
            const SizedBox(height: 0),
            const Text(
              'Congratulation!',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 0),
            const Text(
              'Account created successfully!',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6C757D),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
