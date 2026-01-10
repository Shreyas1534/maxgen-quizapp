import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../data/models/onboarding_model.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  var currentPage = 0.obs;

  final List<OnboardingPageModel> onboardingPages = [
    OnboardingPageModel(
      imagePath: 'assets/onboarding_1.png',
      title: 'Welcome To QuizCash',
      description: 'Turn Knowledge Into Cash Instantly!',
    ),
    OnboardingPageModel(
      imagePath: 'assets/onboarding_2.png',
      title: 'Play & Learn',
      description:
          'Fun And Challenging Quizzes Across Coding, Math, Engineering & More.',
    ),
    OnboardingPageModel(
      imagePath: 'assets/onboarding_3.png',
      title: 'Compete & Earn Rewards',
      description:
          'Compete With Others And Win Real Cash. Play Anytime, Anywhere.',
    ),
  ];

  void nextPage() {
    if (currentPage.value < onboardingPages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      /// FIXED: load Login Binding
      Get.offAllNamed('/login');
    }
  }

  void skip() {
    /// FIXED: load Login Binding
    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
