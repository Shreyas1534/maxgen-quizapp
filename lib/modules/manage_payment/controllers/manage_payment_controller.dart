import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ManagePaymentController extends GetxController {
  // -- Expansion States --
  // "Pay using UPI ID" (Matches your existing 'Setup new UPI ID' logic)
  var isUpiIdExpanded = false.obs;

  // New Sections
  var isUpiAppExpanded = true.obs; // Open by default as per screenshot
  var isNetBankingExpanded = false.obs;
  var isCardExpanded = false.obs;

  // -- Selection Logic --
  // Tracks which UPI app is selected (e.g., 'google_pay', 'phonepe')
  var selectedUpiApp = ''.obs;

  // -- Text Controllers --
  late TextEditingController defaultUpiController; // Keeping existing logic
  late TextEditingController newUpiController;

  @override
  void onInit() {
    super.onInit();
    defaultUpiController = TextEditingController(text: "999999999@payu");
    newUpiController = TextEditingController();
  }

  @override
  void onClose() {
    defaultUpiController.dispose();
    newUpiController.dispose();
    super.onClose();
  }

  // -- Toggles --
  void toggleUpiId() {
    isUpiIdExpanded.value = !isUpiIdExpanded.value;
    // Optional: Collapse others when one opens
    if (isUpiIdExpanded.value) _collapseOthers('upi_id');
  }

  void toggleUpiApp() {
    isUpiAppExpanded.value = !isUpiAppExpanded.value;
    if (isUpiAppExpanded.value) _collapseOthers('upi_app');
  }

  void toggleNetBanking() {
    isNetBankingExpanded.value = !isNetBankingExpanded.value;
    if (isNetBankingExpanded.value) _collapseOthers('netbanking');
  }

  void toggleCard() {
    isCardExpanded.value = !isCardExpanded.value;
    if (isCardExpanded.value) _collapseOthers('card');
  }

  // Helper to keep UI clean (accordian style)
  void _collapseOthers(String current) {
    if (current != 'upi_id') isUpiIdExpanded.value = false;
    if (current != 'upi_app') isUpiAppExpanded.value = false;
    if (current != 'netbanking') isNetBankingExpanded.value = false;
    if (current != 'card') isCardExpanded.value = false;
  }
}
