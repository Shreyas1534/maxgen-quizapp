import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz/modules/quiz_report/controllers/quiz_report_controller.dart';
// Import your NavigationController
import 'package:quiz/modules/navigationbar/controllers/controllers/navigation_controller.dart';

class QuizReportView extends StatelessWidget {
  const QuizReportView({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Controller for Data (Score, stats, etc.)
    final quizController = Get.put(QuizReportController());

    // 2. Controller for Navigation (Bottom Bar)
    final navController = Get.put(NavigationController());

    // Ensure index is set to 1 (Quiz) when this page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navController.selectedIndex.value = 1;
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB),
      body: Stack(
        children: [
          // 1. Orange Header Background
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            decoration: const BoxDecoration(
              color: Color(0xFFFFC61F),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
          ),

          // 2. Main Scrollable Content
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        _buildScoreCircle(quizController),
                        const SizedBox(height: 30),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              _buildStatsCard(quizController),
                              const SizedBox(height: 20),
                              _buildRewardCard(quizController),
                              const SizedBox(height: 20),
                              _buildActionButtons(quizController),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100), // Space for Navbar
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 3. Floating Bottom Navbar (Using NavigationController)
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildCustomNavbar(navController),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            child: const Row(
              children: [
                Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
                Text("Back",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS USING QUIZ CONTROLLER (DATA) ---

  Widget _buildScoreCircle(QuizReportController controller) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.2),
      ),
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 5),
              )
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Your Score",
              style: TextStyle(
                color: Colors.black54,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 5),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "${controller.score}",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  const TextSpan(
                    text: "pt",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard(QuizReportController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildStatItem(
                color: const Color(0xFF5271FF),
                label: controller.completionPercentage,
                subLabel: "Completion",
              ),
              _buildStatItem(
                color: const Color(0xFF5271FF),
                label: "${controller.totalQuestions}",
                subLabel: "Total Question",
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildStatItem(
                color: const Color(0xFF00C853),
                label: "${controller.correctAnswers}",
                subLabel: "Correct",
              ),
              _buildStatItem(
                color: const Color(0xFFFF5252),
                label: "${controller.wrongAnswers}",
                subLabel: "Wrong",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required Color color,
    required String label,
    required String subLabel,
  }) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6, right: 10),
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      color: color, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(subLabel,
                  style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRewardCard(QuizReportController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
      decoration: BoxDecoration(
        color: const Color(0xFF00C853),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00C853).withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text("Congratulation",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text("You win ₹${controller.rewardAmount}",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: controller.onClaimReward,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            ),
            child: const Text("Claim",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          )
        ],
      ),
    );
  }

  Widget _buildActionButtons(QuizReportController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSquareBtn(
            icon: Icons.refresh,
            label: "Review\nanswer",
            onTap: controller.onReviewAnswer),
        _buildSquareBtn(
            icon: Icons.person_outline,
            label: "Leader\nboard",
            onTap: controller.onLeaderboard),
        _buildSquareBtn(
            icon: Icons.share_outlined,
            label: "Share\nscore",
            onTap: controller.onShareScore),
      ],
    );
  }

  Widget _buildSquareBtn({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Colors.black87),
            const SizedBox(height: 8),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1.2)),
          ],
        ),
      ),
    );
  }

  // --- NAVBAR (USING NAVIGATION CONTROLLER) ---

  Widget _buildCustomNavbar(NavigationController controller) {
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
      int index, IconData icon, String label, NavigationController controller) {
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
