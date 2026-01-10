import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz/modules/quiz_feature/views/quiz_view.dart'; // ✅ Correct import

class SubscriptionDialog extends StatelessWidget {
  const SubscriptionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("One Time Fees",
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const Text("Get Unlimited Access to All Quizzes",
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                const Divider(height: 30),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Why Join QuizCash ?",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 10),

                _buildBenefitRow("Answer quickly to earn more points"),
                _buildBenefitRow("Access all quizzes"),
                _buildBenefitRow("Win cash rewards"),
                _buildBenefitRow("Priority reward claiming"),
                _buildBenefitRow("Best for students!"),
                _buildBenefitRow("Refer and earn more money"),
                _buildBenefitRow("Valid for 30 days"),

                const SizedBox(height: 20),

                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF3D00),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "₹100 / 30 Days",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),

                // ✅ Pay button now goes to QuizView
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      Get.toNamed('/quizview'); // 🔥 Navigation fixed
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      "Pay Now",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
