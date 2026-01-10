import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SignUpController extends GetxController {
  var name = ''.obs;
  var email = ''.obs;
  var password = ''.obs;

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void signUp() async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields.',
          backgroundColor: Colors.red.shade100, colorText: Colors.red);
      return;
    }

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));
      if (!GetUtils.isEmail(email.value))
        throw Exception('Invalid email format.');
      if (password.value.length < 6)
        throw Exception('Password must be at least 6 characters.');

      Get.snackbar('Success', 'Account created successfully!',
          backgroundColor: Colors.green.shade100, colorText: Colors.green);

      // After signup, navigate back to Login
      Get.offAllNamed('/login'); // Optional: if you use named routes
    } catch (e) {
      Get.snackbar(
          'Sign-up Failed', e.toString().replaceFirst('Exception: ', ''),
          backgroundColor: Colors.red.shade100, colorText: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    // Navigate back to Login screen
    Get.back();
  }

  void goToForgotPassword() {
    Get.snackbar('Navigation', 'Go to Forgot Password Screen');
  }
}
