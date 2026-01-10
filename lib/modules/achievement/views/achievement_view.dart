import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/achievement_controller.dart';

class AchievementView extends StatelessWidget {
  const AchievementView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AchievementController());

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Cream background
      body: Stack(
        children: [
          // 1. Top Yellow Background
          Container(
            height: 280,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFC107),
                  Color(0xFFFFD54F),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // 2. AppBar
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.arrow_back_ios,
                            size: 20, color: Colors.black),
                      ),
                      const Text(
                        "Achievements", // Or "Profile" as per image
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // 3. User Profile Header Card
                        _buildHeaderCard(),

                        // 4. Tab Switcher (Badge / Stats)
                        const SizedBox(height: 20),
                        _buildTabSwitcher(controller),

                        // 5. Dynamic Content (Badge Grid or Stats View)
                        const SizedBox(height: 20),
                        Obx(() => controller.currentTabIndex.value == 0
                            ? _buildBadgeGrid(controller)
                            : _buildStatsView(controller)),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildHeaderCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        children: [
          // Avatar
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFFFCDD2),
                child: Icon(Icons.face_3, size: 45, color: Colors.brown),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                    color: Colors.black87, shape: BoxShape.circle),
                child: const Icon(Icons.edit, color: Colors.white, size: 12),
              )
            ],
          ),
          const SizedBox(height: 10),
          const Text("Sakshi mishra",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text("sakshimishra025@gmail.com",
              style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 15),
          const Divider(thickness: 0.5),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem("Total Quiz", "12", "💡"),
              _buildVerticalDivider(),
              _buildStatItem("Level", "Bronz", "🥉"),
              _buildVerticalDivider(),
              _buildStatItem("Total Earning", "170", "💸"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(width: 1, height: 30, color: Colors.grey.shade300);
  }

  Widget _buildStatItem(String label, String value, String icon) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 12)),
            const SizedBox(width: 4),
            Text(value,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        )
      ],
    );
  }

  Widget _buildTabSwitcher(AchievementController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTabBtn(controller, "Badge", 0),
          _buildTabBtn(controller, "Stats", 1),
        ],
      ),
    );
  }

  Widget _buildTabBtn(
      AchievementController controller, String label, int index) {
    return Obx(() {
      bool isActive = controller.currentTabIndex.value == index;
      return GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isActive ? Colors.black : Colors.grey,
              ),
            ),
            const SizedBox(height: 5),
            if (isActive)
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                    color: Colors.black, shape: BoxShape.circle),
              )
          ],
        ),
      );
    });
  }

  // --- BADGE SECTION ---

  Widget _buildBadgeGrid(AchievementController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1), // Light yellow bg for badges
        borderRadius: BorderRadius.circular(20),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.9,
        ),
        itemCount: controller.badges.length,
        itemBuilder: (context, index) {
          final badge = controller.badges[index];
          return Container(
            decoration: BoxDecoration(
              color: badge['bg'],
              shape: BoxShape.circle, // Using Circle for simplicity
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Icon(
              badge['icon'],
              color: badge['color'],
              size: 30,
            ),
          );
        },
      ),
    );
  }

  // --- STATS SECTION ---

  Widget _buildStatsView(AchievementController controller) {
    return Column(
      children: [
        // Monthly Stats Card
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              // Dropdown placeholder
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Monthly", style: TextStyle(fontSize: 12)),
                      Icon(Icons.keyboard_arrow_down, size: 16)
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "You have played a total 12\nquizzes this month!",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 20),
              // Circular Progress
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: 17 / 20,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey.shade100,
                      color: const Color(0xFFFFC107),
                    ),
                  ),
                  const Column(
                    children: [
                      Text("17/20",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      Text("quiz played",
                          style: TextStyle(fontSize: 10, color: Colors.grey)),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 30),
              // Small Stats Row
              Row(
                children: [
                  Expanded(
                      child: _buildSmallStatCard(
                          "08", "Quiz Skip", Colors.white, Colors.black)),
                  const SizedBox(width: 15),
                  Expanded(
                      child: _buildSmallStatCard("12", "Quiz Won",
                          const Color(0xFFFFC107), Colors.white)),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Performance Chart Card
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8E1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.orange.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Top performance by\ncategory",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade300, shape: BoxShape.circle),
                    child: const Icon(Icons.bar_chart, size: 16),
                  )
                ],
              ),
              const SizedBox(height: 15),
              // Legend
              const Row(
                children: [
                  _LegendItem(label: "Math"),
                  SizedBox(width: 15),
                  _LegendItem(label: "C++"),
                  SizedBox(width: 15),
                  _LegendItem(label: "Java"),
                ],
              ),
              const SizedBox(height: 20),
              // Bar Chart Visualization
              SizedBox(
                height: 150,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: controller.chartData.map((data) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 30,
                          height: 120 * (data['percent'] as double),
                          decoration: BoxDecoration(
                            color: const Color(0xFF424242),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          data['display'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Questions\nAnswered",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 8, color: Colors.grey.shade600),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSmallStatCard(
      String value, String label, Color bgColor, Color textColor) {
    bool isDark = textColor == Colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.black : Colors.black)),
              Text(label,
                  style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.black54 : Colors.grey)),
            ],
          ),
          Icon(Icons.emoji_events,
              size: 18, color: isDark ? Colors.black : Colors.grey),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  const _LegendItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
              color: Color(0xFF424242), shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
