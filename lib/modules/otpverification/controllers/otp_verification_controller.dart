import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/splash_otp_verified.dart';

class OtpVerificationController extends GetxController {
  var isLoading = false.obs;
  var remainingTime = 45.obs;

  Timer? _timer;

  final List<TextEditingController> otpControllers =
      List.generate(4, (_) => TextEditingController());

  var otpCode = ''.obs;

  @override
  void onInit() {
    super.onInit();
    for (var controller in otpControllers) {
      controller.addListener(_syncOtpFromControllers);
    }
    startTimer();
  }

  void _syncOtpFromControllers() {
    otpCode.value = otpControllers.map((c) => c.text).join();
  }

  void updateOtpCode() => _syncOtpFromControllers();

  void startTimer() {
    remainingTime.value = 45;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> resendOtp() async {
    if (remainingTime.value > 0) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));

      Get.snackbar(
        'Code Sent',
        'New OTP sent!',
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green,
      );

      for (var c in otpControllers) {
        c.clear();
      }

      otpCode.value = '';
      startTimer();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp() async {
    if (otpCode.value.length != 4) {
      Get.snackbar(
        'Invalid Code',
        'Enter full 4-digit OTP.',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red,
      );
      return;
    }

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));

      if (otpCode.value == '1234') {
        Get.snackbar(
          'Success',
          'OTP Verified!',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green,
        );

        // ➜ Navigate to splash animation screen
        Get.to(() => const SplashOtpVerifiedScreen());
      } else {
        Get.snackbar(
          'Failed',
          'Invalid OTP.',
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    for (var c in otpControllers) {
      c.removeListener(_syncOtpFromControllers);
      c.dispose();
    }
    super.onClose();
  }
}
