import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart'; // For Clipboard

class ReferAndEarnController extends GetxController {
  var referCode = "BLFF4".obs;

  void copyCode() {
    Clipboard.setData(ClipboardData(text: referCode.value));
    Get.snackbar(
      "Success",
      "Referral code copied to clipboard",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(10),
      duration: const Duration(seconds: 2),
    );
  }

  void shareOnWhatsapp() {
    // Implement WhatsApp share logic here (e.g., using url_launcher)
    // For now, we just show a message
    print("Share on WhatsApp clicked");
  }
}
