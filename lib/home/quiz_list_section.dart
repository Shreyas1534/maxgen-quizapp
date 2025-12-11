import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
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

  // ⭐ Simple formatter (no countdown)
  String formatSimpleTime(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;

    // If duration is only minutes (Live quiz style)
    if (hours == 0) {
      return "${minutes}m";
    }
    return "${hours}h ${minutes}m";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16.0, right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                'See all',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Rebuilds when quizzes change
          Obx(
            () => Column(
              children: quizzes.map((quiz) {
                // ⭐ NEW — Simple readable time
                String startTime = formatSimpleTime(quiz.startsIn);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: QuizCard(
                    title: quiz.title,
                    difficulty: quiz.difficulty,
                    startTime: startTime,
                    icon: quiz.iconPath,
                    isUpcoming: !isLiveQuiz,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
