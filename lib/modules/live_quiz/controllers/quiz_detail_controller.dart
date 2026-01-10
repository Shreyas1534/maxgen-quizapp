// quiz_detail_controller.dart
import 'package:flutter/material.dart'; // Added for Dialog
import 'package:get/get.dart';
import '../widgets/subscription_dialog.dart'; // We will create this file below

class QuizDetailController extends GetxController {
  final quizTitle = ''.obs;
  final difficulty = ''.obs;
  final endTime = '11:24'.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      quizTitle.value = Get.arguments['title'] ?? 'Coding Basics';
      difficulty.value = Get.arguments['difficulty'] ?? 'Easy';
    }
  }

  void joinQuiz() {
    // Show the custom subscription dialog
    Get.dialog(
      const SubscriptionDialog(),
      barrierDismissible: true,
    );
  }
}
