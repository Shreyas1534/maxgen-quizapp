import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/refer_and_earn_controller.dart';

class ReferAndEarnView extends StatelessWidget {
  const ReferAndEarnView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReferAndEarnController());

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
          "Invite friends",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Section with overlapping Stack
            SizedBox(
              height: 260, // Total height for Stack (Card + Overhang)
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  // 1. Green Background Card
                  Container(
                    height: 220,
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF00796B),
                          Color(0xFF00C853)
                        ], // Green Gradient
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                "Your Total Earning",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Each refer you earn amazing prices",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "₹170.00",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 20), // Space for bottom box
                            ],
                          ),
                        ),
                        // Illustration Placeholder
                        Expanded(
                          flex: 2,
                          child: Image.asset(
                            'assets/refer_banner.png', // Replace with your image
                            fit: BoxFit.contain,
                            errorBuilder: (c, o, s) => const Icon(Icons.people,
                                size: 60, color: Colors.white24),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 2. Overlapping Code Box
                  Positioned(
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Dashed Border Code Area
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.grey,
                                  style: BorderStyle
                                      .solid), // Simulating dashed with solid for simplicity or use DottedBorder package
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Obx(() => Text(
                                      controller.referCode.value,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    )),
                                const SizedBox(width: 10),
                                InkWell(
                                  onTap: controller.copyCode,
                                  child: const Icon(Icons.copy,
                                      size: 18, color: Colors.green),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          // Whatsapp Icon
                          InkWell(
                            onTap: controller.shareOnWhatsapp,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFF25D366), // WhatsApp Green
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.chat_bubble,
                                  color: Colors.white, size: 24),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // How it works Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "How its works",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  _buildStepTile(
                      "01",
                      "Invite your friends via code OR Whatsapp",
                      "More friends more earning",
                      Icons.share),
                  _buildStepTile(
                      "02",
                      "Friend join and play",
                      "Your friend join first quiz and play",
                      Icons.people_outline),
                  _buildStepTile(
                      "03",
                      "Earn money",
                      "your friend join and you earn",
                      Icons.monetization_on_outlined),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Recently Invited Friends
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Recently Invited Friends",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Icon(Icons.arrow_forward_ios,
                          size: 16, color: Colors.black),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildFriendRow(
                      "Jignya Mishra", "You win ₹50", "Remind", true),
                  const Divider(height: 30),
                  _buildFriendRow(
                      "Rahul kumar", "You win ₹50", "Joined", false),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStepTile(
      String number, String title, String subtitle, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.white,
            child: Icon(icon,
                color: Colors.brown,
                size: 24), // Using generic icons, replace with assets if needed
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFriendRow(
      String name, String earnings, String btnText, bool isRemind) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              earnings,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54),
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isRemind ? const Color(0xFF00C853) : const Color(0xFF212121),
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            minimumSize: const Size(80, 36),
            elevation: 0,
          ),
          child: Text(btnText),
        ),
      ],
    );
  }
}
