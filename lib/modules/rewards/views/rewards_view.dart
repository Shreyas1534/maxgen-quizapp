import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz/modules/quiz_report/controllers/quiz_report_controller.dart';
// Import your NavigationController
import 'package:quiz/modules/navigationbar/controllers/controllers/navigation_controller.dart';

class RewardsView extends StatelessWidget {
  const RewardsView({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Controller for Data (Rewards list, balance)
    final quizController = Get.put(QuizReportController());

    // 2. Controller for Navigation (Bottom Bar)
    final navController = Get.put(NavigationController());

    // Ensure index is set to 2 (Rewards) when this page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navController.selectedIndex.value = 2;
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Cream background
      body: Stack(
        children: [
          // 1. Top Yellow Background (Header)
          Container(
            height: 130, // Covers header area
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFFFC107), // Amber/Yellow
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    // Navigate back to Quiz Report (Index 1) using NavigationController
                    navController.changeTabIndex(1);
                  },
                  icon: const Icon(Icons.arrow_back_ios,
                      color: Colors.black, size: 20),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    "Rewards",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 70), // Spacing for header
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // -- Balance Card --
                          _buildBalanceCard(quizController),
                          const SizedBox(height: 20),

                          // -- Tabs (All, Redeem, History) --
                          _buildTabs(quizController),
                          const SizedBox(height: 15),

                          // -- Rewards List (Filtered) --
                          Obx(() {
                            final list = quizController.filteredRewards;
                            return ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: list.length,
                              itemBuilder: (context, index) {
                                final item = list[index];
                                return _buildRewardItem(item, quizController);
                              },
                            );
                          }),
                          const SizedBox(height: 100), // Space for Navbar
                        ],
                      ),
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

  // --- UPDATED BALANCE CARD ---
  Widget _buildBalanceCard(QuizReportController controller) {
    return AspectRatio(
      aspectRatio: 389 / 170, // Matches image dimensions
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/balancecard.png',
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }

  // --- TAB SECTION ---
  Widget _buildTabs(QuizReportController controller) {
    return Obx(() {
      int current = controller.currentRewardTab.value;
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _singleTabItem("All", 0, current, controller),
          _singleTabItem("Redeem", 1, current, controller),
          _singleTabItem("History", 2, current, controller),
        ],
      );
    });
  }

  Widget _singleTabItem(String label, int index, int currentIndex,
      QuizReportController controller) {
    bool isSelected = index == currentIndex;
    return GestureDetector(
      onTap: () => controller.changeRewardTab(index),
      child: Container(
        color: Colors.transparent, // Ensures tap area is solid
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.black : Colors.black54,
              ),
            ),
            const SizedBox(height: 4),
            // Underline Indicator
            if (isSelected)
              const SizedBox(
                width: 40, // Width of underline
                child: Divider(color: Colors.black, thickness: 2.5),
              )
            else
              const SizedBox(height: 16 + 2.5),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardItem(
      Map<String, dynamic> item, QuizReportController controller) {
    String status = item['status'];
    bool isClaimable = status == 'Claim';

    // Button Color Logic
    Color btnBgColor;
    if (isClaimable) {
      btnBgColor = const Color(0xFF00C853); // Green
    } else {
      btnBgColor = const Color(0xFF9E9E9E); // Grey
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['title'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "You win ₹${item['amount']}",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: isClaimable ? controller.onClaimReward : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: btnBgColor,
              foregroundColor: Colors.white,
              disabledBackgroundColor: btnBgColor,
              disabledForegroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
              elevation: 0,
            ),
            child: Text(
              status,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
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
            offset: const Offset(0, 10),
          )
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
                  fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
