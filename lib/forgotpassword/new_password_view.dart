import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'new_password_controller.dart';
import '../forgotpassword/new_password_view.dart';
import '../forgotpassword/new_password_binding.dart';

class NewPasswordView extends GetView<NewPasswordController> {
  const NewPasswordView({super.key});

  // Helper function to create the password input field
  Widget _buildPasswordField({
    required TextEditingController textController,
    required String hintText,
    required RxBool isVisible,
    required VoidCallback toggleVisibility,
  }) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: const Color(0xFFDDDDDD), width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: TextField(
            controller: textController,
            obscureText: !isVisible.value, // Hide text if not visible
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              hintText: hintText,
              border: InputBorder.none,
              hintStyle: const TextStyle(color: Color(0xFFAAAAAA)),
              suffixIcon: IconButton(
                icon: Icon(
                  isVisible.value ? Icons.visibility : Icons.visibility_off,
                  color: const Color(0xFF777777),
                ),
                onPressed: toggleVisibility,
              ),
            ),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FF), // Light background color
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Back Arrow Icon
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Get.back(),
                ),
              ),

              const SizedBox(height: 30),

              // 2. Logo Image (Reused from previous screen)
              Image.asset(
                'assets/quizcash.png',
                height: 200,
              ),

              const SizedBox(height: 0),

              // 3. Title
              const Text(
                'New Password',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),

              const SizedBox(height: 40),

              // 4. Enter New Password Field
              _buildPasswordField(
                textController: controller.newPasswordController,
                hintText: 'Enter new password',
                isVisible: controller.isNewPasswordVisible,
                toggleVisibility: controller.toggleNewPasswordVisibility,
              ),

              const SizedBox(height: 20),

              // 5. Confirm Password Field
              _buildPasswordField(
                textController: controller.confirmPasswordController,
                hintText: 'Confirm password',
                isVisible: controller.isConfirmPasswordVisible,
                toggleVisibility: controller.toggleConfirmPasswordVisibility,
              ),

              const SizedBox(height: 20),

              // 6. Password Requirements Text
              const Align(
                alignment: Alignment.center,
                child: Text(
                  'Make sure password contain least 8 digits alphabets numerical.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF777777),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 7. Continue Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: controller.continuePasswordReset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFC107), // Yellow color
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
