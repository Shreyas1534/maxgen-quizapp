import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_theme_controller.dart';

class AppThemeView extends StatelessWidget {
  const AppThemeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppThemeController());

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
          "App Theme",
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
          // Yellow Extension for visual continuity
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

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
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
              child: Obx(() => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildRadioOption(
                        title: "System Default",
                        value: "System Default",
                        groupValue: controller.selectedTheme.value,
                        onChanged: (val) => controller.changeTheme(val!),
                      ),
                      Divider(color: Colors.grey.shade100, height: 1),
                      _buildRadioOption(
                        title: "Light Mode",
                        value: "Light Mode",
                        groupValue: controller.selectedTheme.value,
                        onChanged: (val) => controller.changeTheme(val!),
                      ),
                      Divider(color: Colors.grey.shade100, height: 1),
                      _buildRadioOption(
                        title: "Dark Mode",
                        value: "Dark Mode",
                        groupValue: controller.selectedTheme.value,
                        onChanged: (val) => controller.changeTheme(val!),
                      ),
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioOption({
    required String title,
    required String value,
    required String groupValue,
    required Function(String?) onChanged,
  }) {
    return RadioListTile<String>(
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: const Color(0xFFFFC107), // Yellow active color
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      controlAffinity: ListTileControlAffinity.trailing, // Radio on the right
    );
  }
}
