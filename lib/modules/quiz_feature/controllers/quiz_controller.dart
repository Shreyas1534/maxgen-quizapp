import 'package:get/get.dart';
import 'package:flutter/material.dart';

class QuizController extends GetxController {
  // Navigation Index
  var selectedIndex = 1.obs;

  // Quiz State
  var currentQuestionIndex = 12.obs; // Starting at 13 (index 12)
  var totalQuestions = 20;
  var progress = 0.75.obs;

  // Answer State
  var isAnswered = false.obs;
  var selectedOptionIndex = (-1).obs;
  var correctOptionIndex = 0.obs;

  // Data for Logic
  final List<Map<String, dynamic>> questions = List.generate(
      20,
      (index) => {
            "question": "Q${index + 1}. What does HTML stand for?",
            "options": [
              "A. Hyper Text Markup Language",
              "B. High Transfer Machine Language",
              "C. Home Tool Media Language",
              "D. Hyperlinks Text Multiple Language"
            ],
            "answer": 0
          });

  @override
  void onInit() {
    super.onInit();
    _loadQuestion();
  }

  void _loadQuestion() {
    // Reset state for the new question
    isAnswered.value = false;
    selectedOptionIndex.value = -1;
    correctOptionIndex.value = questions[currentQuestionIndex.value]['answer'];
  }

  void checkAnswer(int index) {
    if (isAnswered.value) return;

    selectedOptionIndex.value = index;
    isAnswered.value = true;

    // Update progress calculation
    progress.value = (currentQuestionIndex.value + 1) / totalQuestions;
  }

  void nextQuestion() {
    if (currentQuestionIndex.value < totalQuestions - 1) {
      currentQuestionIndex.value++;
      _loadQuestion();
    } else {
      // --- UPDATED NAVIGATION LOGIC ---
      // Navigate to Report Screen
      Get.offNamed('/quizreport');
    }
  }

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  // Helper for button text
  String get buttonText =>
      currentQuestionIndex.value == totalQuestions - 1 ? "Submit" : "Next";
}
