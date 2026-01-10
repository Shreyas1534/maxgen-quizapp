import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppThemeController extends GetxController {
  // Observable to hold the selected theme value
  // Options: 'System Default', 'Light Mode', 'Dark Mode'
  var selectedTheme = 'System Default'.obs;

  void changeTheme(String theme) {
    selectedTheme.value = theme;

    // Logic to actually change the app theme
    if (theme == 'Dark Mode') {
      Get.changeThemeMode(ThemeMode.dark);
    } else if (theme == 'Light Mode') {
      Get.changeThemeMode(ThemeMode.light);
    } else {
      Get.changeThemeMode(ThemeMode.system);
    }
  }
}
