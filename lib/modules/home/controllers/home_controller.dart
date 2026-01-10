import 'package:get/get.dart';
import 'package:flutter/material.dart';

class QuizModel {
  final String title;
  final String difficulty;
  final String iconPath;
  final Duration startsIn;

  QuizModel(this.title, this.difficulty, this.iconPath, this.startsIn);
}

class WinnerModel {
  final String name;
  final String amount;
  final String avatarPath;

  WinnerModel({
    required this.name,
    required this.amount,
    required this.avatarPath,
  });
}

class HomeController extends GetxController {
  final RxList<QuizModel> liveQuizzes = <QuizModel>[
    QuizModel('Coding Basics', 'Easy', 'assets/icons/code.png',
        const Duration(minutes: 11, seconds: 24)),
    QuizModel('Oops C#', 'Hard', 'assets/icons/csharp.png',
        const Duration(minutes: 11, seconds: 24)),
    QuizModel('Python', 'Mid', 'assets/icons/python.png',
        const Duration(minutes: 11, seconds: 24)),
    QuizModel('Python', 'Mid', 'assets/icons/python.png',
        const Duration(minutes: 11, seconds: 24)),
    QuizModel('Python', 'Mid', 'assets/icons/python.png',
        const Duration(minutes: 11, seconds: 24)),
  ].obs;

  final RxList<QuizModel> upcomingQuizzes = <QuizModel>[
    QuizModel('Coding Basics', 'Easy', 'assets/icons/code.png',
        const Duration(hours: 2, minutes: 10, seconds: 20)),
    QuizModel('Oops C#', 'Hard', 'assets/icons/csharp.png',
        const Duration(hours: 5, minutes: 2, seconds: 24)),
    QuizModel('Python', 'Mid', 'assets/icons/python.png',
        const Duration(hours: 12, minutes: 5, seconds: 10)),
    QuizModel('Python', 'Mid', 'assets/icons/python.png',
        const Duration(hours: 12, minutes: 5, seconds: 10)),
    QuizModel('Python', 'Mid', 'assets/icons/python.png',
        const Duration(hours: 12, minutes: 5, seconds: 10)),
  ].obs;

  final List<WinnerModel> recentWinners = [
    WinnerModel(name: 'Rakesh', amount: '₹50', avatarPath: 'assets/rakesh.png'),
    WinnerModel(name: 'Monica', amount: '₹50', avatarPath: 'assets/monica.png'),
    WinnerModel(name: 'Harry', amount: '₹70', avatarPath: 'assets/harry.png'),
    WinnerModel(name: 'Rakesh', amount: '₹60', avatarPath: 'assets/rakesh.png'),
    WinnerModel(name: 'Monica', amount: '₹40', avatarPath: 'assets/monica.png'),
    WinnerModel(name: 'Harry', amount: '₹20', avatarPath: 'assets/harry.png'),
  ];

  final RxBool showAllLive = false.obs;
  final RxBool showAllUpcoming = false.obs;

  void toggleLive() => showAllLive.value = !showAllLive.value;
  void toggleUpcoming() => showAllUpcoming.value = !showAllUpcoming.value;
}
