import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_quizzes_controller.dart';

class MyQuizzesView extends StatelessWidget {
  const MyQuizzesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyQuizzesController());

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB), // Cream background
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107), // Yellow Header
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "My Quizzes",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune, color: Colors.black), // Filter Icon
            onPressed: () => _showFilterModal(context, controller),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Yellow Header Extension with Tabs
          Container(
            padding: const EdgeInsets.only(bottom: 15),
            decoration: const BoxDecoration(
              color: Color(0xFFFFC107),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: _buildTabs(controller),
          ),

          // 2. List Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Obx(() {
                // Determine which list to show
                final List<QuizDataModel> listToShow =
                    controller.currentTabIndex.value == 0
                        ? controller.pastQuizzes
                        : controller.upcomingQuizzes;

                return ListView.separated(
                  itemCount: listToShow.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    return _buildQuizCard(listToShow[index]);
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // --- TABS SECTION ---
  Widget _buildTabs(MyQuizzesController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTabItem(controller, "Past", 0),
          _buildTabItem(controller, "Upcoming", 1),
        ],
      ),
    );
  }

  Widget _buildTabItem(
      MyQuizzesController controller, String label, int index) {
    return Obx(() {
      final bool isActive = controller.currentTabIndex.value == index;
      return GestureDetector(
        onTap: () => controller.switchTab(index),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isActive ? Colors.black : Colors.black54,
              ),
            ),
            const SizedBox(height: 4),
            // Underline for active tab
            if (isActive)
              Container(
                height: 3,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(2),
                ),
              )
            else
              const SizedBox(
                  height: 3), // Placeholder to keep height consistent
          ],
        ),
      );
    });
  }

  // --- CARD SECTION ---
  Widget _buildQuizCard(QuizDataModel quiz) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Side: Text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                quiz.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                quiz.subtitle,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
              if (quiz.isUpcoming) ...[
                const SizedBox(height: 4),
                Text(
                  quiz.timeInfo, // "Starts in..."
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ],
          ),

          // Right Side: Button
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.black54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            child: Text(
              quiz.buttonText,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- FILTER MODAL SECTION ---
  void _showFilterModal(BuildContext context, MyQuizzesController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
              // 1. Handle Bar
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // 2. Title
              const Text(
                "Filter by Date & Time",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // 3. Date/Time Chips Display
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Date Chip
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                "${controller.selectedDate.value.day} ${_getMonth(controller.selectedDate.value.month)}, ${controller.selectedDate.value.year}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Time Chip
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              TimeOfDay? newTime = await showTimePicker(
                                context: context,
                                initialTime: controller.selectedTime.value,
                              );
                              if (newTime != null) {
                                controller.updateTime(newTime);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  controller.selectedTime.value.format(context),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )),
              ),

              const SizedBox(height: 10),

              // 4. Calendar Widget
              Expanded(
                child: Theme(
                  data: ThemeData(
                    colorScheme: const ColorScheme.light(
                      primary: Color(0xFF2196F3), // Blue selection circle
                      onPrimary: Colors.white,
                      surface: Colors.white,
                      onSurface: Colors.black,
                    ),
                  ),
                  child: CalendarDatePicker(
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    onDateChanged: (newDate) {
                      controller.updateDate(newDate);
                    },
                  ),
                ),
              ),

              // 5. Apply Button
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: controller.applyFilter,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text("Apply Filter"),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getMonth(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return months[month - 1];
  }
}
