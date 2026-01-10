import 'package:get/get.dart';
import 'package:quiz/modules/quiz_report/views/quiz_report_view.dart';
import 'package:quiz/modules/rewards/views/rewards_view.dart';
import 'package:quiz/modules/account/views/account_view.dart';
import 'package:quiz/modules/home/views/home_view.dart'; // Uncommented this

class NavigationController extends GetxController {
  // Observable for the current tab index
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    // Prevent reloading the same page
    if (selectedIndex.value == index) return;

    selectedIndex.value = index;

    // Navigation Logic
    switch (index) {
      case 0:
        Get.off(() => const HomeView(),
            transition: Transition.fadeIn); // Uncommented logic
        break;
      case 1:
        Get.off(() => const QuizReportView(), transition: Transition.fadeIn);
        break;
      case 2:
        Get.off(() => const RewardsView(), transition: Transition.fadeIn);
        break;
      case 3:
        Get.off(() => const AccountView(), transition: Transition.fadeIn);
        break;
    }
  }
}
