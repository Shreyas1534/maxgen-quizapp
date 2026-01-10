import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class QuizReportController extends GetxController {
  // --- Quiz Results Data ---
  final int totalQuestions = 20;
  final int correctAnswers = 13;
  final int wrongAnswers = 7;
  final int score = 150;
  final int rewardAmount = 50;

  // --- Rewards Screen Data (You might want to move this to a RewardsController later) ---
  var currentRewardTab = 0.obs;
  final double totalBalance = 170.00;

  final List<Map<String, dynamic>> rewardsList = [
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Claimed'},
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Expired'},
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Claim'},
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Claim'},
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Claimed'},
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Expired'},
    {'title': 'Coding Basics', 'amount': 50, 'status': 'Claim'},
  ];

  List<Map<String, dynamic>> get filteredRewards {
    if (currentRewardTab.value == 1) {
      return rewardsList.where((item) => item['status'] == 'Claim').toList();
    } else if (currentRewardTab.value == 2) {
      return rewardsList
          .where((item) =>
              item['status'] == 'Claimed' || item['status'] == 'Expired')
          .toList();
    }
    return rewardsList;
  }

  void changeRewardTab(int index) {
    currentRewardTab.value = index;
  }

  // --- Form & Logic ---
  final TextEditingController upiController = TextEditingController();
  String get completionPercentage => "100%";

  void onClaimReward() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Claim Instant",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () {
                    Get.back();
                    _showSuccessDialog();
                  },
                  child: const Text("Claim"))
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(24)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Payment Success",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Lottie.asset('assets/done.json',
                  width: 150, height: 150, repeat: false),
              const SizedBox(height: 10),
              const Text("Your Rewards has been \ntransferred safely.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black54)),
            ],
          ),
        ),
      ),
    );
  }

  void onReviewAnswer() {
    // Logic for reviewing answers
  }
  void onLeaderboard() {
    // Logic for leaderboard
  }
  void onShareScore() {
    // Logic for sharing score
  }
}
