import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic structure of the screen
    return Scaffold(
      backgroundColor:
          const Color(0xFFF9F9F9), // Light background color from the image
      // SafeArea ensures the content is not hidden by notches/status bar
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
                  onPressed: () => Get.back(), // GetX navigation to go back
                ),
              ),

              const SizedBox(height: 30),

              // 2. Logo Image
              Image.asset(
                'assets/quizcash.png', // The asset path you specified
                height: 200, // Adjust size as needed
              ),

              const SizedBox(height: 0),

              // 3. Title
              const Text(
                'Forgot Password',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333), // Dark text color
                ),
              ),

              const SizedBox(height: 10),

              // 4. Subtitle
              const Text(
                'Enter your Email OR Phone',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF777777), // Grey text color
                ),
              ),

              const SizedBox(height: 40),

              // 5. Input Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30), // Rounded corners
                  border: Border.all(color: const Color(0xFFDDDDDD), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextField(
                    controller: controller
                        .inputController, // Link to controller's input controller
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: 'Enter your Email / Phone',
                      border: InputBorder.none, // Remove the default underline
                      hintStyle: TextStyle(color: Color(0xFFAAAAAA)),
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 6. "Back to Sign-in" Text Link
              GestureDetector(
                onTap: () {
                  // In a real app, you would navigate to the sign-in page
                  // Example: Get.offAllNamed('/signin');
                  print('Navigate back to Sign-in');
                },
                child: const Text(
                  'Back to Sign-in',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF777777),
                    // Apply bold only to 'Sign-in'
                    // For simplicity, applying to the whole text:
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 7. Send Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: controller.sendPasswordResetRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFFFFC107), // Yellow color from the image
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Send',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // White text color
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
