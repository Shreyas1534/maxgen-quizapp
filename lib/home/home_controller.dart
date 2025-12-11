import 'package:get/get.dart';

class QuizModel {
  final String title;
  final String difficulty;
  final String iconPath;
  final Duration startsIn;

  QuizModel(this.title, this.difficulty, this.iconPath, this.startsIn);
}

class HomeController extends GetxController {
  final RxList<QuizModel> liveQuizzes = <QuizModel>[
    QuizModel(
      'Coding Basics',
      'Easy',
      'assets/icons/code.png',
      const Duration(minutes: 11, seconds: 24),
    ),
    QuizModel(
      'Oops C#',
      'Hard',
      'assets/icons/csharp.png',
      const Duration(minutes: 11, seconds: 24),
    ),
    QuizModel(
      'Python',
      'Mid',
      'assets/icons/python.png',
      const Duration(minutes: 11, seconds: 24),
    ),
  ].obs;

  final RxList<QuizModel> upcomingQuizzes = <QuizModel>[
    QuizModel(
      'Coding Basics',
      'Easy',
      'assets/icons/code.png',
      const Duration(hours: 2, minutes: 10, seconds: 20),
    ),
    QuizModel(
      'Oops C#',
      'Hard',
      'assets/icons/csharp.png',
      const Duration(hours: 5, minutes: 2, seconds: 24),
    ),
    QuizModel(
      'Python',
      'Mid',
      'assets/icons/python.png',
      const Duration(hours: 12, minutes: 5, seconds: 10),
    ),
  ].obs;

  // ➤ FIX: Added missing function
  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return "$hours:$minutes:$seconds";
  }
}
