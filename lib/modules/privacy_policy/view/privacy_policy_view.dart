import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Cream background
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107), // Yellow
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Policy",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Yellow Header Extension for visual continuity
          Container(
            height: 20,
            decoration: const BoxDecoration(
              color: Color(0xFFFFC107),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Privacy Policy & Terms",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Last updated: 24 November 2025",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // White Content Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                                height: 1.5),
                            children: [
                              TextSpan(text: "Welcome to "),
                              TextSpan(
                                  text: "QuizCash.\n",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(
                                  text:
                                      "Your privacy is important to us. This Privacy Policy explains how we collect, use, and protect your information when you use our mobile application."),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Section 1
                        const Text(
                          "1. Information We Collect",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "We may collect the following data when you use the app:",
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        _buildBulletPoint(
                            "Personal details (Name, Email, Phone number)"),
                        _buildBulletPoint(
                            "Profile information (Branch, PRN, Roll Number, College ID)"),
                        _buildBulletPoint(
                            "Usage data (quizzes played, scores, rewards)"),
                        _buildBulletPoint(
                            "Device information (device type, OS version, IP address)"),
                        _buildBulletPoint(
                            "UPI details for reward payout (We do NOT store or share any payment-sensitive data.)"),

                        const SizedBox(height: 20),

                        // Section 2
                        const Text(
                          "2. How We Use Your Information",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Your data is used for:",
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        _buildBulletPoint("Creating your account"),
                        _buildBulletPoint("Enabling quiz participation"),
                        _buildBulletPoint("Calculating rewards and payouts"),
                        _buildBulletPoint("Improving app performance"),
                        _buildBulletPoint("Sending notifications and updates"),
                        _buildBulletPoint(
                            "Preventing fraud or suspicious activity"),

                        const SizedBox(height: 20),
                        const Text(
                          "We never sell your personal data.",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                  fontSize: 14, height: 1.4, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
