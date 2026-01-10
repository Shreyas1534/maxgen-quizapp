import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/manage_payment_controller.dart';

class ManagePaymentView extends StatelessWidget {
  const ManagePaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ManagePaymentController());

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Cream background
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107), // Yellow
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Manage Payment",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // -- Header Row --
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Select payment method",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C853), // Green
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.lock, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text(
                        "100% Secure",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Note: I have kept the original "Default UPI" logic hidden or integrated
            // if needed, but below is the list strictly matching your screenshot.

            const SizedBox(height: 10),

            // ------------------------------------------
            // 1. Pay using UPI ID (Your existing logic)
            // ------------------------------------------
            _buildExpandableCard(
              isExpanded: controller.isUpiIdExpanded,
              onTap: controller.toggleUpiId,
              title: "Pay using UPI ID",
              // Using a specific icon color/style to match screenshot
              icon: Icons.api, // Placeholder for the UPI logo
              iconColor: Colors.orange,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Add your UPI ID",
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.newUpiController,
                    decoration: InputDecoration(
                      hintText: "Enter here",
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 15),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildYellowButton(text: "Pay now", onPressed: () {}),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ------------------------------------------
            // 2. Pay using UPI App (NEW)
            // ------------------------------------------
            _buildExpandableCard(
              isExpanded: controller.isUpiAppExpanded,
              onTap: controller.toggleUpiApp,
              title: "Pay using UPI App",
              icon: Icons.apps,
              iconColor: Colors.orange,
              child: Column(
                children: [
                  _buildRadioOption(
                    controller,
                    value: "bhim",
                    label: "BHIM App",
                    assetIcon: Icons
                        .account_balance_wallet, // Replace with Image.asset if available
                  ),
                  _buildRadioOption(
                    controller,
                    value: "gpay",
                    label: "Google Pay",
                    assetIcon: Icons.g_mobiledata, // Replace with GPay logo
                  ),
                  _buildRadioOption(
                    controller,
                    value: "phonepe",
                    label: "PhonePe",
                    assetIcon: Icons.phone_android, // Replace with PhonePe logo
                  ),
                  _buildRadioOption(
                    controller,
                    value: "paytm",
                    label: "Paytm",
                    assetIcon: Icons.payment, // Replace with Paytm logo
                  ),

                  const SizedBox(height: 15),

                  // Only show "Pay now" if an app is selected
                  Obx(() => controller.selectedUpiApp.value.isNotEmpty
                      ? _buildYellowButton(text: "Pay now", onPressed: () {})
                      : const SizedBox.shrink()),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ------------------------------------------
            // 3. Netbanking (NEW)
            // ------------------------------------------
            _buildExpandableCard(
              isExpanded: controller.isNetBankingExpanded,
              onTap: controller.toggleNetBanking,
              title: "Netbanking",
              icon: Icons.account_balance, // Bank icon
              iconColor: Colors.blue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select your Bank",
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 10),
                  // Placeholder for bank list
                  DropdownButtonFormField<String>(
                    items: ["HDFC", "SBI", "ICICI", "Axis"].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (_) {},
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        hintText: "Choose Bank"),
                  ),
                  const SizedBox(height: 15),
                  _buildYellowButton(text: "Pay now", onPressed: () {}),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ------------------------------------------
            // 4. Credit/Debit Cards (NEW)
            // ------------------------------------------
            _buildExpandableCard(
              isExpanded: controller.isCardExpanded,
              onTap: controller.toggleCard,
              title: "Credit/Debit Cards",
              icon: Icons.credit_card, // Card icon
              iconColor: Colors.orangeAccent,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                        hintText: "Card Number",
                        prefixIcon: const Icon(Icons.credit_card),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8)),
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 10)),
                  ),
                  const SizedBox(height: 15),
                  _buildYellowButton(text: "Pay now", onPressed: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -- Helper: Radio Option Row --
  Widget _buildRadioOption(
    ManagePaymentController controller, {
    required String value,
    required String label,
    required IconData assetIcon,
  }) {
    return Obx(() => Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade100))),
          child: RadioListTile<String>(
            value: value,
            groupValue: controller.selectedUpiApp.value,
            onChanged: (val) => controller.selectedUpiApp.value = val!,
            activeColor: Colors.blue, // Blue radio selection
            contentPadding: EdgeInsets.zero,
            title: Row(
              children: [
                // Icon Placeholder box
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(assetIcon, size: 20, color: Colors.black54),
                ),
                const SizedBox(width: 12),
                Text(label,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ));
  }

  // -- Helper: Yellow Action Button --
  Widget _buildYellowButton(
      {required String text, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFC107),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: Text(text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // -- Helper: Expandable Card --
  Widget _buildExpandableCard({
    required RxBool isExpanded,
    required VoidCallback onTap,
    required String title,
    required Widget child,
    required IconData icon,
    Color iconColor = Colors.black,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Obx(() => Column(
            children: [
              InkWell(
                onTap: onTap,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12), bottom: Radius.circular(12)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    children: [
                      // Using the specific icon passed
                      Icon(icon, size: 22, color: iconColor),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Icon(
                        isExpanded.value
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.black45,
                      ),
                    ],
                  ),
                ),
              ),
              if (isExpanded.value) ...[
                const Divider(height: 1, thickness: 0.5),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: child,
                ),
              ],
            ],
          )),
    );
  }
}
