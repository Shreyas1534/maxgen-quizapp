import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../forgotpassword/new_password_view.dart';
import '../forgotpassword/new_password_binding.dart';

class ForgotPasswordController extends GetxController {
  var emailOrPhone = ''.obs;

  final TextEditingController inputController = TextEditingController();

  void sendPasswordResetRequest() {
    if (emailOrPhone.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your Email or Phone number.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    print('Sending reset request for: ${emailOrPhone.value}');

    Get.snackbar(
      'Success',
      'Password reset link/code sent to ${emailOrPhone.value}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // ⭐ Navigate to New Password Screen
    Get.to(
      () => const NewPasswordView(),
      binding: NewPasswordBinding(),
    );
  }

  @override
  void onInit() {
    inputController.addListener(() {
      emailOrPhone.value = inputController.text;
    });
    super.onInit();
  }

  @override
  void onClose() {
    inputController.dispose();
    super.onClose();
  }
}
