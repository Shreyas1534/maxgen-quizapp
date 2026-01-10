import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import the views
import 'package:quiz/modules/achievement/views/achievement_view.dart';
import 'package:quiz/modules/my_quizzes/views/my_quizzes_view.dart';
import 'package:quiz/modules/profile_creation/views/profile_view.dart';
import 'package:quiz/modules/profile_creation/bindings/profile_binding.dart';
import 'package:quiz/modules/manage_payment/views/manage_payment_view.dart';
import 'package:quiz/modules/notifications/views/notification_view.dart';
import 'package:quiz/modules/app_theme/views/app_theme_view.dart';
import 'package:quiz/modules/support/views/support_view.dart';
import 'package:quiz/modules/privacy_policy/view/privacy_policy_view.dart';

// --- NEW IMPORT ADDED HERE ---
import 'package:quiz/modules/refer_and_earn/views/refer_and_earn_view.dart';

// Import NavigationController
import 'package:quiz/modules/navigationbar/controllers/controllers/navigation_controller.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Initialize NavigationController
    // Using Get.put to ensure it exists if not already created
    final controller = Get.put(NavigationController());

    // 2. Set the index to 3 (Account) whenever this view opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.selectedIndex.value = 3;
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Cream background
      body: Stack(
        children: [
          // 1. Top Yellow Gradient Background
          Container(
            height: 300,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFC107), // Deep Yellow
                  Color(0xFFFFD54F), // Lighter Yellow
                  Color(0xFFFFFBEB), // Blend into cream
                ],
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(controller),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // -- Profile Card Section --
                        _buildProfileHeader(),
                        const SizedBox(height: 20),

                        // -- Refer & Earn Banner --
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: AspectRatio(
                            aspectRatio: 361 / 65,
                            child: Image.asset(
                              'assets/frame198.png',
                              fit: BoxFit.fill,
                              errorBuilder: (c, o, s) => Container(
                                color: Colors.green,
                                child: const Center(
                                    child: Text("Refer & Earn Banner",
                                        style: TextStyle(color: Colors.white))),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // -- Your Activity Section --
                        _buildSectionTitle("Your Activity"),

                        // My Quizzes Option
                        _buildMenuOption(
                          "My Quizzes",
                          onTap: () => Get.to(() => const MyQuizzesView()),
                        ),

                        // Edit Profile Option
                        _buildMenuOption(
                          "Edit Profile",
                          // We must provide the binding because ProfileView uses GetView
                          onTap: () => Get.to(() => const ProfileView(),
                              binding: ProfileBinding()),
                        ),

                        // Achievement Option
                        _buildMenuOption(
                          "Achievement",
                          onTap: () => Get.to(() => const AchievementView()),
                        ),

                        // --- UPDATED REFER & EARN NAVIGATION ---
                        _buildMenuOption(
                          "Refer & Earn",
                          onTap: () => Get.to(() => const ReferAndEarnView()),
                        ),
                        // ---------------------------------------

                        // Manage Payment Option
                        _buildMenuOption(
                          "Manage Payment",
                          isLast: true,
                          onTap: () => Get.to(() => const ManagePaymentView()),
                        ),

                        const SizedBox(height: 20),

                        // -- App Settings Section --
                        _buildSectionTitle("App Settings & Support"),

                        // Notification Option
                        _buildMenuOption(
                          "Notification",
                          onTap: () => Get.to(() => const NotificationView()),
                        ),

                        // App Theme Option
                        _buildMenuOption(
                          "App Theme",
                          onTap: () => Get.to(() => const AppThemeView()),
                        ),

                        // Help & Support Option
                        _buildMenuOption(
                          "Help & support",
                          onTap: () => Get.to(() => const SupportView()),
                        ),

                        // Privacy Policy Navigation
                        _buildMenuOption(
                          "Privacy Policy & Terms",
                          isLast: true,
                          onTap: () => Get.to(() => const PrivacyPolicyView()),
                        ),

                        const SizedBox(height: 30),

                        // -- Logout Button --
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                // Add Logout Logic Here
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF3B30), // Red
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                "Logout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),
                        const Text(
                          "App Version 0.0.1",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const SizedBox(height: 100), // Space for Navbar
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

  // Updated to accept NavigationController
  Widget _buildAppBar(NavigationController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              // Navigate back to Home (Index 0)
              controller.changeTabIndex(0);
            },
            icon:
                const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          ),
          const Text(
            "Profile",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        // The White Card
        Container(
          margin: const EdgeInsets.only(top: 50, left: 20, right: 20),
          padding:
              const EdgeInsets.only(top: 60, bottom: 20, left: 20, right: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                "Sakshi mishra",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "sakshimishra025@gmail.com",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              const Divider(color: Colors.grey, thickness: 0.2),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildProfileStat("Total Quiz", "12", "💡"),
                  Container(width: 1, height: 30, color: Colors.grey.shade300),
                  _buildProfileStat("Level", "Bronz", "🥉"),
                  Container(width: 1, height: 30, color: Colors.grey.shade300),
                  _buildProfileStat("Total Earning", "170", "💸"),
                ],
              ),
            ],
          ),
        ),

        // The Avatar
        Positioned(
          top: 0,
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 45,
                  backgroundColor: Color(0xFFFFCDD2), // Light Pink
                  child: Icon(Icons.face_3, size: 50, color: Colors.brown),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.black87,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.edit,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileStat(String label, String value, String icon) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 12)),
            const SizedBox(width: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  // UPDATED: Added onTap callback
  Widget _buildMenuOption(String title,
      {bool isLast = false, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: isLast
              ? BorderSide.none
              : BorderSide(color: Colors.grey.shade100, width: 1),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 16, color: Colors.black54),
        onTap: onTap ?? () {}, // Execute onTap if provided
      ),
    );
  }

  // --- NAVBAR (Updated to use NavigationController) ---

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
                      isActive ? const Color(0xFFFFC107) : Colors.transparent,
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
