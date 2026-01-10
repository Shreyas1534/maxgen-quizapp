import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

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
          "Support",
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
                    "Help & support",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Phone Support Card
                  _buildSupportCard(
                    icon: Icons.phone_in_talk,
                    title: "Our 24*7 Customer support",
                    subtitle: "022227610846",
                  ),

                  const SizedBox(height: 15),

                  // Email Support Card
                  _buildSupportCard(
                    icon: Icons.mail_outline,
                    title: "Mail us on",
                    subtitle: "support@quizcash.com",
                  ),

                  const SizedBox(height: 30),

                  // FAQs Section
                  const Text(
                    "Frequently Asked Questions (FAQs)",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // FAQ Container
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Theme(
                      // Removes default divider borders from ExpansionTile
                      data: Theme.of(context)
                          .copyWith(dividerColor: Colors.transparent),
                      child: Column(
                        children: [
                          _buildFAQTile(
                            "1. How do I earn rewards in the app?",
                            "You can earn rewards by participating in quizzes, daily challenges, and referring friends to the app.",
                          ),
                          _buildDivider(),
                          _buildFAQTile(
                            "2. When will I receive my payout?",
                            "Payouts are usually processed within 24–48 hours after you request a withdrawal. Make sure your UPI ID is correct to avoid delays.",
                            initiallyExpanded: true,
                          ),
                          _buildDivider(),
                          _buildFAQTile(
                            "3. Can I change my profile details later?",
                            "Yes, you can edit your personal information by visiting the 'Edit Profile' section in your account settings.",
                          ),
                          _buildDivider(),
                          _buildFAQTile(
                            "4. Why is my account temporarily locked?",
                            "Accounts are usually locked for security reasons if suspicious activity is detected. Please contact support for assistance.",
                          ),
                          _buildDivider(),
                          _buildFAQTile(
                            "5. How many quizzes can I play in a day?",
                            "There is no limit! You can play as many available quizzes as you like throughout the day.",
                          ),
                        ],
                      ),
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

  Widget _buildSupportCard(
      {required IconData icon,
      required String title,
      required String subtitle}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ]),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.black, // Black circle background
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQTile(String question, String answer,
      {bool initiallyExpanded = false}) {
    return ExpansionTile(
      initiallyExpanded: initiallyExpanded,
      tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      title: Text(
        question,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
      childrenPadding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      iconColor: Colors.black,
      collapsedIconColor: Colors.black,
      children: [
        Text(
          answer,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, thickness: 1, color: Colors.grey.shade200);
  }
}
