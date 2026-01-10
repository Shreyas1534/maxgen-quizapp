import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quiz_detail_controller.dart';
import '../widgets/instruction_row.dart';

class QuizDetailView extends StatelessWidget {
  const QuizDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(QuizDetailController());

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Obx(
          () => Text(
            'Live Quiz: ${controller.quizTitle.value}',
            style: const TextStyle(
                color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Banner (361 x 140)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/quizison.jpg',
                  width: 361,
                  height: 140,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 2. Main Quiz Info Card
            _buildQuizInfoCard(controller),

            // 3. Rules & Instructions
            _buildRulesSection(),

            // 4. Reward Section
            _buildRewardSection(),

            // 5. Join Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => controller.joinQuiz(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFB800), // Yellow/Orange
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Join now',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
              ),
            ),

            // ⭐ 6. Footer IMAGE (Updated as requested)
            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Image.asset(
                "assets/footer.png", // <-- FOOTER IMAGE
                width: 300,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizInfoCard(QuizDetailController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // Light grayish blue
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF424242),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.code, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Text(
                          controller.quizTitle.value,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        )),
                    Text(
                      "End in ${controller.endTime.value}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12)),
                child: Obx(
                  () => Text(
                    controller.difficulty.value,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 30),
          const Text("Total Questions: 10 Questions",
              style: TextStyle(height: 1.5)),
          const Text("Total Time: 10 Minutes", style: TextStyle(height: 1.5)),
          const Text("Reward: Win ₹50", style: TextStyle(height: 1.5)),
          const Text("Attempts Allowed: 1 Attempt Only",
              style: TextStyle(height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildRulesSection() {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Rules & Instructions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          InstructionRow(text: "Answer quickly to earn more points"),
          InstructionRow(text: "You cannot go back to previous questions"),
          InstructionRow(text: "Once submitted, answers cannot be changed"),
          InstructionRow(text: "Internet disconnection may auto-submit"),
          InstructionRow(
              text: "Rewards will be added after result declaration"),
        ],
      ),
    );
  }

  Widget _buildRewardSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Reward",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFFF3D00), // Red
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "Instant win ₹50",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
