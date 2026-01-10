import 'package:get/get.dart';
import 'package:flutter/material.dart';

// Unified Model for both Past and Upcoming
class QuizDataModel {
  final String title;
  final String subtitle; // e.g., "HTML/CSS"
  final String timeInfo; // e.g., "Starts in 02:10:20" or Date for past
  final String buttonText; // "Result" or "Notify"
  final bool isUpcoming;

  QuizDataModel({
    required this.title,
    required this.subtitle,
    required this.timeInfo,
    required this.buttonText,
    required this.isUpcoming,
  });
}

class MyQuizzesController extends GetxController {
  // 0 = Past, 1 = Upcoming
  var currentTabIndex = 0.obs;

  // Date Selection for Filter
  var selectedDate = DateTime.now().obs;
  var selectedTime = TimeOfDay.now().obs;

  // Data Lists
  var pastQuizzes = <QuizDataModel>[].obs;
  var upcomingQuizzes = <QuizDataModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadMockData();
  }

  void switchTab(int index) {
    currentTabIndex.value = index;
  }

  void updateDate(DateTime date) {
    selectedDate.value = date;
  }

  void updateTime(TimeOfDay time) {
    selectedTime.value = time;
  }

  void applyFilter() {
    // Add logic here to filter the lists based on selectedDate/Time
    Get.back(); // Close modal
    Get.snackbar("Filter Applied",
        "Showing results for ${selectedDate.value.toString().split(' ')[0]}");
  }

  void loadMockData() {
    // Mock Data matching the image
    pastQuizzes.addAll([
      QuizDataModel(
        title: "Coding Basics",
        subtitle: "HTML/CSS",
        timeInfo: "Completed",
        buttonText: "Result",
        isUpcoming: false,
      ),
      QuizDataModel(
        title: "Flutter Intro",
        subtitle: "Dart/Widgets",
        timeInfo: "Completed",
        buttonText: "Result",
        isUpcoming: false,
      ),
      QuizDataModel(
        title: "Logic Master",
        subtitle: "Algorithms",
        timeInfo: "Completed",
        buttonText: "Result",
        isUpcoming: false,
      ),
      QuizDataModel(
        title: "Design Systems",
        subtitle: "UI/UX",
        timeInfo: "Completed",
        buttonText: "Result",
        isUpcoming: false,
      ),
    ]);

    upcomingQuizzes.addAll([
      QuizDataModel(
        title: "Coding Basics",
        subtitle: "HTML/CSS",
        timeInfo: "Starts in 02:10:20",
        buttonText: "Notify",
        isUpcoming: true,
      ),
      QuizDataModel(
        title: "Python 101",
        subtitle: "Data Science",
        timeInfo: "Starts in 05:30:00",
        buttonText: "Notify",
        isUpcoming: true,
      ),
      QuizDataModel(
        title: "React Native",
        subtitle: "Mobile Dev",
        timeInfo: "Starts in 12:00:00",
        buttonText: "Notify",
        isUpcoming: true,
      ),
    ]);
  }
}
