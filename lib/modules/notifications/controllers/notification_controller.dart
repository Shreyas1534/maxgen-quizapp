import 'package:get/get.dart';

class NotificationController extends GetxController {
  // Observables for switch states
  var pushNotification = true.obs;
  var emailAlerts = false.obs;
  var quizReminders = true.obs;
  var rewardsUpdates = false.obs;

  void togglePushNotification(bool value) {
    pushNotification.value = value;
  }

  void toggleEmailAlerts(bool value) {
    emailAlerts.value = value;
  }

  void toggleQuizReminders(bool value) {
    quizReminders.value = value;
  }

  void toggleRewardsUpdates(bool value) {
    rewardsUpdates.value = value;
  }
}
