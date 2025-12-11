import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'home_controller.dart';

import 'category_card.dart';

import 'quiz_list_section.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Welcome, Sakshi 👋',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.red),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBanner('assets/quizison.jpg'),

            QuizListSection(
              title: 'Live Quizzes',
              quizzes: controller.liveQuizzes,
              isLiveQuiz: true,
            ),

            _buildCategoriesSection(),

            QuizListSection(
              title: 'Upcoming Quizzes',
              quizzes: controller.upcomingQuizzes,
              isLiveQuiz: false,
            ),

            // ⭐ FOOTER IMAGE ADDED HERE ⭐

            _buildBanner('assets/referandearn.jpg'),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ⭐ REUSABLE BANNER WIDGET (same for both images)

  Widget _buildBanner(String imagePath) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: AspectRatio(
        aspectRatio: 361 / 140,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Categories',
                style: TextStyle(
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
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CategoryCard(
                    title: 'Mechanical',
                    icon: Icons.settings,
                    color: Colors.orange),
                CategoryCard(
                    title: 'Civil',
                    icon: Icons.architecture,
                    color: Colors.amber),
                CategoryCard(
                    title: 'Electrical',
                    icon: Icons.flash_on,
                    color: Colors.yellow),
                CategoryCard(
                    title: 'Computer',
                    icon: Icons.computer,
                    color: Colors.blue),
                CategoryCard(
                    title: 'Chemical',
                    icon: Icons.science,
                    color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
