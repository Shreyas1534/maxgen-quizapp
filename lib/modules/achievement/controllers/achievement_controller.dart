import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AchievementController extends GetxController {
  // 0 = Badge, 1 = Stats
  var currentTabIndex = 0.obs;

  void changeTab(int index) {
    currentTabIndex.value = index;
  }

  // --- Mock Data for Badges ---
  final List<Map<String, dynamic>> badges = [
    {
      "icon": Icons.access_time_filled,
      "color": const Color(0xFF4DB6AC), // Teal
      "bg": const Color(0xFFE0F2F1),
      "locked": false,
    },
    {
      "icon": Icons.bar_chart_rounded,
      "color": const Color(0xFFFFB74D), // Orange
      "bg": const Color(0xFFFFF3E0),
      "locked": false,
    },
    {
      "icon": Icons.sentiment_satisfied_alt,
      "color": const Color(0xFF64B5F6), // Blue
      "bg": const Color(0xFFE3F2FD),
      "locked": false,
    },
    {
      "icon": Icons.lock,
      "color": const Color(0xFFE57373), // Red
      "bg": const Color(0xFFFFEBEE),
      "locked": true,
    },
    {
      "icon": Icons.lock,
      "color": const Color(0xFF7986CB), // Indigo
      "bg": const Color(0xFFE8EAF6),
      "locked": true,
    },
    {
      "icon": Icons.lock,
      "color": const Color(0xFF90A4AE), // Grey
      "bg": const Color(0xFFECEFF1),
      "locked": true,
    },
  ];

  // --- Mock Data for Stats Chart ---
  final List<Map<String, dynamic>> chartData = [
    {"label": "Math", "percent": 0.35, "display": "3/10"},
    {"label": "C++", "percent": 0.80, "display": "8/10"},
    {"label": "Java", "percent": 0.60, "display": "6/10"},
  ];
}
