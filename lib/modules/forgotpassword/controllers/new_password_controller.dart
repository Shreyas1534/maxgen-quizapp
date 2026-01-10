import 'package:get/get.dart';
import 'package:flutter/material.dart';

class NewPasswordController extends GetxController {
  // Reactive variables for password visibility
  var isNewPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;

  // Controllers for the input fields
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Reactive variables to hold the input values
  var newPassword = ''.obs;
  var confirmPassword = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Listen to changes in the text fields
    newPasswordController.addListener(() {
      newPassword.value = newPasswordController.text;
    });
    confirmPasswordController.addListener(() {
      confirmPassword.value = confirmPasswordController.text;
    });
  }

  // Toggle password visibility
  void toggleNewPasswordVisibility() {
    isNewPasswordVisible.value = !isNewPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  // Validation and Submission Logic
  void continuePasswordReset() {
    // 1. Check for empty fields
    if (newPassword.value.isEmpty || confirmPassword.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter and confirm your new password.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    // 2. Check password strength (at least 8 characters, alphanumeric)
    final password = newPassword.value;
    final hasLength = password.length >= 8;
    // Regex for checking if it contains at least one alphabet and one number
    final hasAlphanumeric = password.contains(RegExp(r'[a-zA-Z]')) &&
        password.contains(RegExp(r'[0-9]'));

    if (!hasLength || !hasAlphanumeric) {
      Get.snackbar(
        'Error',
        'Password must contain at least 8 digits, alphabets, and numerical characters.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    // 3. Check if passwords match
    if (newPassword.value != confirmPassword.value) {
      Get.snackbar(
        'Error',
        'Passwords do not match.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    // --- Simulation of API call to update password ---
    print('Password update successful!');

    Get.snackbar(
      'Success',
      'Your password has been reset successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // Navigate to the Sign-in screen after success
    // Get.offAllNamed('/signin');
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
