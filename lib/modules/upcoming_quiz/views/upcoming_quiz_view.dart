import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/upcoming_quiz_controller.dart';

class UpcomingQuizView extends StatelessWidget {
  const UpcomingQuizView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpcomingQuizController());

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Light cream background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Upcoming Quiz: Oops C#",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('assets/quizison.jpg', fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),

            // ⭐ UPDATED COLOR HERE -> 0xFFF8C12B
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8C12B), // <---- Updated as requested
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.orange.shade400,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text(
                            "C#",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Oops C#",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          Text("Starts in 02:10:20",
                              style: TextStyle(fontSize: 14)),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(20)),
                        child: const Text("Easy",
                            style:
                                TextStyle(color: Colors.white, fontSize: 12)),
                      )
                    ],
                  ),
                  const Divider(
                      height: 30, thickness: 1, color: Colors.black12),
                  _buildInfoRow("Total Questions: 10 Questions"),
                  _buildInfoRow("Total Time: 10 Minutes"),
                  _buildInfoRow("Reward: Win ₹50"),
                  _buildInfoRow("Attempts Allowed: 1 Attempt Only"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text("Start in",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _timerBox(
                            "${controller.hours.value.toString().padLeft(2, '0')}h"),
                        const SizedBox(width: 10),
                        _timerBox(
                            "${controller.minutes.value.toString().padLeft(2, '0')}m"),
                        const SizedBox(width: 10),
                        _timerBox(
                            "${controller.seconds.value.toString().padLeft(2, '0')}s"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            _buildRulesSection(),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[800],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text("Notify",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
              ),
            ),

            const SizedBox(height: 20),
            Image.asset('assets/footer.png', fit: BoxFit.contain),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(text,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
    );
  }

  Widget _timerBox(String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Text(time,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildRulesSection() {
    final rules = [
      "Answer quickly to earn more points",
      "You cannot go back to previous questions",
      "Once submitted, answers cannot be changed",
      "Internet disconnection may auto-submit",
      "Rewards will be added after result declaration"
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Rules & Instructions",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const Divider(),
        ...rules.map(
          (rule) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 18),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(rule,
                        style: const TextStyle(
                            fontSize: 13, color: Colors.black87))),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
