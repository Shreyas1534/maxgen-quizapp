import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_controller.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationController());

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
          "Notification",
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
          // Yellow Extension (for visual continuity if needed, or just AppBar)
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
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildSwitchCard(
                    title: "Push Notification",
                    subtitle: "You will receive updates",
                    value: controller.pushNotification,
                    onChanged: controller.togglePushNotification,
                  ),
                  const SizedBox(height: 15),
                  _buildSwitchCard(
                    title: "Email Alerts",
                    subtitle: "Expect daily updates from us.",
                    value: controller.emailAlerts,
                    onChanged: controller.toggleEmailAlerts,
                  ),
                  const SizedBox(height: 15),
                  _buildSwitchCard(
                    title: "Quiz reminders",
                    subtitle: "Updates from us regrading quizzes.",
                    value: controller.quizReminders,
                    onChanged: controller.toggleQuizReminders,
                  ),
                  const SizedBox(height: 15),
                  _buildSwitchCard(
                    title: "Rewards updates",
                    subtitle: "your wining rewards status updates",
                    value: controller.rewardsUpdates,
                    onChanged: controller.toggleRewardsUpdates,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchCard({
    required String title,
    required String subtitle,
    required RxBool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Obx(() => Switch(
                value: value.value,
                onChanged: onChanged,
                activeColor: Colors.white,
                activeTrackColor:
                    const Color(0xFF4C6FFF), // Blueish purple from image
                inactiveThumbColor: Colors.grey.shade400,
                inactiveTrackColor: Colors.grey.shade200,
              )),
        ],
      ),
    );
  }
}
