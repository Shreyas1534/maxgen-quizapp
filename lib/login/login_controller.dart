import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LoginController extends GetxController {
  var email = ''.obs;
  var password = ''.obs;

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login() async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter email and password.',
        backgroundColor: const Color(0xFFFFE5E5),
        colorText: const Color(0xFF93000A),
      );
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;

    Get.offNamed('/otp');
  }

  // ✅ UPDATED: Navigate to Forgot Password Screen
  void forgotPassword() {
    Get.toNamed('/forgot');
  }

  void signUp() {
    Get.toNamed('/signup');
  }
}
