import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'quiz_card.dart';

class QuizListSection extends StatelessWidget {
  final String title;
  final RxList<QuizModel> quizzes;
  final bool isLiveQuiz;

  const QuizListSection({
    super.key,
    required this.title,
    required this.quizzes,
    this.isLiveQuiz = false,
  });

  String formatSimpleTime(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    if (hours == 0) return "${minutes}m";
    return "${hours}h ${minutes}m";
  }

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      final visibleQuizzes = isLiveQuiz
          ? (controller.showAllLive.value
              ? quizzes.toList()
              : quizzes.take(3).toList())
          : (controller.showAllUpcoming.value
              ? quizzes.toList()
              : quizzes.take(3).toList());

      return Padding(
        padding: const EdgeInsets.only(top: 24.0, left: 16.0, right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () => isLiveQuiz
                      ? controller.toggleLive()
                      : controller.toggleUpcoming(),
                  child: Text(
                    isLiveQuiz
                        ? (controller.showAllLive.value
                            ? "Collapse"
                            : "See all")
                        : (controller.showAllUpcoming.value
                            ? "Collapse"
                            : "See all"),
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              children: visibleQuizzes.map((quiz) {
                String start = formatSimpleTime(quiz.startsIn);

                return GestureDetector(
                  onTap: () {
                    if (isLiveQuiz) {
                      Get.toNamed('/quizdetail', arguments: {
                        "title": quiz.title,
                        "difficulty": quiz.difficulty,
                      });
                    } else {
                      Get.toNamed('/upcomingquiz', arguments: {
                        "title": quiz.title,
                        "difficulty": quiz.difficulty,
                      });
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: QuizCard(
                      title: quiz.title,
                      difficulty: quiz.difficulty,
                      startTime: start,
                      icon: quiz.iconPath,
                      isUpcoming: !isLiveQuiz,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      );
    });
  }
}
