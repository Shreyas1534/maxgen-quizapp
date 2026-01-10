import 'package:flutter/material.dart';

class QuizCard extends StatelessWidget {
  final String title;

  final String difficulty;

  final String startTime;

  final String icon;

  final bool isUpcoming;

  const QuizCard({
    super.key,
    required this.title,
    required this.difficulty,
    required this.startTime,
    required this.icon,
    this.isUpcoming = false,
  });

  Color _getDifficultyColor() {
    switch (difficulty) {
      case 'Easy':
        return Colors.green;

      case 'Hard':
        return Colors.red.shade700;

      case 'Mid':
        return Colors.blue.shade700;

      default:
        return Colors.grey;
    }
  }

  // Determine the background color based on the section

  Color _getBackgroundColor() {
    return isUpcoming ? Colors.amber.shade300 : Colors.grey.shade100;
  }

  // Determine the text color based on the section

  Color _getTextColor() {
    return isUpcoming ? Colors.black87 : Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(12),
        border: isUpcoming ? null : Border.all(color: Colors.grey.shade300),
        boxShadow: isUpcoming
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          // Placeholder for the icon/image

          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: isUpcoming ? Colors.white : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.code, // Using a generic icon for lack of actual asset paths

              color: _getTextColor(),

              size: 24,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: _getTextColor(),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Difficulty Tag

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getDifficultyColor(),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        difficulty,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  isUpcoming ? 'Starts in: $startTime' : 'Starts in $startTime',
                  style: TextStyle(
                    fontSize: 12,
                    color: isUpcoming
                        ? Colors.brown.shade700
                        : Colors.grey.shade600,
                    fontWeight:
                        isUpcoming ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.keyboard_arrow_right,
            color: Colors.black54,
          ),
        ],
      ),
    );
  }
}
