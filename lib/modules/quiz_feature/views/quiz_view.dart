import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quiz_controller.dart';

class QuizView extends StatelessWidget {
  const QuizView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(QuizController());

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB),
      body: Stack(
        children: [
          // 1. Background Orange Top Section
          Container(
            height: 300,
            decoration: const BoxDecoration(
              color: Color(0xFFFFC61F),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        _buildQuestionCardWithOverlappingCircle(controller),
                        const SizedBox(height: 20),
                        const Text(
                          "Options",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Roboto',
                          ),
                        ),
                        const SizedBox(height: 15),
                        _buildOptionsList(controller),
                        const SizedBox(height: 30),
                        _buildNextButton(controller),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 3. Floating Bottom Navbar
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildCustomNavbar(controller),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            child: const Row(
              children: [
                Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
                Text("Back",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildTimerHeader(),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.help_outline, color: Colors.black, size: 20),
            label: const Text("Help",
                style: TextStyle(color: Colors.black, fontSize: 16)),
          )
        ],
      ),
    );
  }

  Widget _buildTimerHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: const Text("24 : 24",
          style: TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildQuestionCardWithOverlappingCircle(QuizController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 260,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.only(
                  top: 50, left: 20, right: 20, bottom: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF5271FF),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF5271FF).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() => Text(
                      "Question ${controller.currentQuestionIndex.value + 1}/${controller.totalQuestions}",
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w500))),
                  const SizedBox(height: 15),
                  Obx(() => Text(
                        controller.questions[
                            controller.currentQuestionIndex.value]['question'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            height: 1.3,
                            fontWeight: FontWeight.bold),
                      )),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.1), blurRadius: 10)
                  ]),
              padding: const EdgeInsets.all(6),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 80,
                    width: 80,
                    child: Obx(() => CircularProgressIndicator(
                          value: controller.progress.value,
                          strokeWidth: 8,
                          strokeCap: StrokeCap.round,
                          backgroundColor: const Color(0xFFE0E0E0),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF5271FF)),
                        )),
                  ),
                  Obx(() => Text(
                      "${(controller.progress.value * 100).toInt()}%",
                      style: const TextStyle(
                          color: Color(0xFF5271FF),
                          fontSize: 18,
                          fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsList(QuizController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Obx(() {
        List<String> options = controller
            .questions[controller.currentQuestionIndex.value]['options'];
        int correctIndex = controller.correctOptionIndex.value;
        int selectedIndex = controller.selectedOptionIndex.value;
        bool isAnswered = controller.isAnswered.value;

        return Column(
          children: List.generate(options.length, (index) {
            Color borderColor = Colors.grey.shade300;
            Color textColor = Colors.black87;
            Color bgColor = Colors.white;
            IconData? statusIcon;
            Color iconColor = Colors.transparent;

            if (isAnswered) {
              if (index == correctIndex) {
                borderColor = const Color(0xFF00C853);
                textColor = const Color(0xFF00C853);
                bgColor = const Color(0xFFE6F9F0);
                statusIcon = Icons.check_circle;
                iconColor = const Color(0xFF00C853);
              } else if (index == selectedIndex && index != correctIndex) {
                borderColor = Colors.red;
                textColor = Colors.red;
                bgColor = const Color(0xFFFDECEE);
                statusIcon = Icons.cancel;
                iconColor = Colors.red;
              }
            }

            return GestureDetector(
              onTap: () => controller.checkAnswer(index),
              child: Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        options[index],
                        style: TextStyle(
                          fontSize: 15,
                          color: textColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (statusIcon != null)
                      Icon(statusIcon, color: iconColor, size: 24),
                  ],
                ),
              ),
            );
          }),
        );
      }),
    );
  }

  Widget _buildNextButton(QuizController controller) {
    return Obx(() {
      bool isEnabled = controller.isAnswered.value;

      return ElevatedButton(
        onPressed: isEnabled ? () => controller.nextQuestion() : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isEnabled ? const Color(0xFFFFC61F) : const Color(0xFFBDBDBD),
          elevation: 0,
          fixedSize: const Size(200, 55),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(
          controller.buttonText,
          style: const TextStyle(
              color: Colors.black87, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      );
    });
  }

  Widget _buildCustomNavbar(QuizController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
      height: 75,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 10))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(0, Icons.home_rounded, "Home", controller),
          _navItem(1, Icons.lightbulb, "Quiz", controller),
          _navItem(2, Icons.card_giftcard, "Rewards", controller),
          _navItem(3, Icons.person_rounded, "Account", controller),
        ],
      ),
    );
  }

  Widget _navItem(
      int index, IconData icon, String label, QuizController controller) {
    return Obx(() {
      bool isActive = controller.selectedIndex.value == index;
      return GestureDetector(
        onTap: () => controller.changeTabIndex(index),
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: EdgeInsets.symmetric(
                    horizontal: isActive ? 22 : 0, vertical: 5),
                decoration: BoxDecoration(
                  color:
                      isActive ? const Color(0xFFFFC61F) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  icon,
                  color: isActive ? Colors.black : Colors.grey.shade500,
                  size: 24,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                    fontSize: 11,
                    color: isActive ? Colors.black : Colors.grey.shade500,
                    fontWeight: isActive ? FontWeight.w800 : FontWeight.w500),
              ),
            ],
          ),
        ),
      );
    });
  }
}
